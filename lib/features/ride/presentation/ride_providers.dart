import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../core/errors/failures.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/providers.dart';
import '../../../core/utils/logger.dart';
import '../../../mock/mock_web_socket_channel.dart';
import '../../../services/websocket_service.dart';
import '../data/ride_local_store.dart';
import '../domain/ride.dart';
import '../domain/ride_event.dart';
import '../domain/ride_reducer.dart';
import '../domain/ride_state_machine.dart';
import 'active_ride_state.dart';
import 'ride_di.dart';

/// Timing knobs (overridden with tiny values in tests).
class RideTuning {
  const RideTuning({
    this.staleAfter = const Duration(seconds: 8),
    this.checkEvery = const Duration(seconds: 1),
    this.pollEvery = const Duration(seconds: 5),
  });

  /// No location update for this long ⇒ mark location as stale.
  final Duration staleAfter;
  final Duration checkEvery;

  /// REST fallback poll interval while location is stale.
  final Duration pollEvery;
}

final rideTuningProvider = Provider<RideTuning>((_) => const RideTuning());
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

final rideLocalStoreProvider = Provider<RideLocalStore>(
    (ref) => RideLocalStore(ref.watch(sharedPreferencesProvider)));

/// Mock mode: in-memory channel talking to the simulator. Real mode: a real
/// WebSocket to `WS_URL/rides/{id}`.
final channelFactoryProvider = Provider<ChannelFactory>((ref) {
  final env = ref.watch(envProvider);
  if (env.useMock) {
    final engine = ref.watch(mockEngineProvider);
    return (rideId) => MockWebSocketChannel(engine, rideId);
  }
  return (rideId) => WebSocketChannel.connect(Uri.parse('${env.wsUrl}/rides/$rideId'));
});

final rideSocketServiceProvider = Provider<RideSocketService>((ref) {
  final service = RideSocketService(channelFactory: ref.watch(channelFactoryProvider));
  ref.onDispose(service.dispose);
  return service;
});

/// The ride currently being tracked. Combines WebSocket events (fast path)
/// with REST re-syncs (source of truth) and applies both through the ride
/// state machine so invalid / out-of-order updates can never corrupt state.
class ActiveRideNotifier extends Notifier<ActiveRideState> {
  StreamSubscription<RideEvent>? _eventSub;
  StreamSubscription<SocketStatus>? _statusSub;
  Timer? _staleTimer;
  Timer? _pollTimer;
  bool _dropped = false; // socket was down since last connected

  RideSocketService get _socket => ref.read(rideSocketServiceProvider);
  RideTuning get _tuning => ref.read(rideTuningProvider);
  DateTime _now() => ref.read(clockProvider)();

  @override
  ActiveRideState build() {
    ref.onDispose(_stopTracking);
    return const ActiveRideState();
  }

  // ----------------------------------------------------------- lifecycle

  /// Begin tracking a freshly created or restored ride.
  void start(Ride ride) {
    _stopTracking();
    state = ActiveRideState(
      ride: ride,
      etaAnchor: _now(),
      lastLocationAt: ride.driverLocation == null ? null : _now(),
    );
    ref.read(rideLocalStoreProvider).saveActiveRideId(ride.id);
    if (ride.status.isTerminal) {
      _onTerminal();
      return;
    }
    _eventSub = _socket.events.listen(_onEvent);
    _statusSub = _socket.status.listen(_onSocketStatus);
    _staleTimer = Timer.periodic(_tuning.checkEvery, (_) => _checkStale());
    _dropped = false;
    unawaited(_socket.connect(ride.id));
  }

  /// Restore an in-progress ride after an app restart.
  Future<void> restore() async {
    if (state.ride != null) return;
    final store = ref.read(rideLocalStoreProvider);
    final id = store.readActiveRideId();
    if (id == null) return;
    try {
      final ride = await ref.read(getRideUseCaseProvider)(id);
      if (ride.status.isTerminal) {
        await store.clear();
        return;
      }
      start(ride);
    } on NotFoundFailure {
      await store.clear(); // server forgot it
    } on Failure catch (f) {
      appLog('restore failed: $f', name: 'ride'); // keep id; retry later
    }
  }

  /// Forget the ride (after the summary / cancellation is acknowledged).
  Future<void> clear() async {
    _stopTracking();
    state = const ActiveRideState();
    await ref.read(rideLocalStoreProvider).clear();
    await _socket.disconnect();
  }

  void dismissFailure() => state = state.copyWith(failure: null);

  // ------------------------------------------------------------ real-time

  void _onEvent(RideEvent event) {
    final ride = state.ride;
    if (ride == null) return;
    switch (RideReducer.apply(ride, event)) {
      case Applied(ride: final next):
        final gotLocation = event is DriverLocationUpdate || event is DriverAssigned;
        state = state.copyWith(
          ride: next,
          lastLocationAt: gotLocation ? _now() : state.lastLocationAt,
          locationStale: gotLocation ? false : state.locationStale,
          etaAnchor: next.etaSeconds != ride.etaSeconds ? _now() : state.etaAnchor,
        );
        if (gotLocation) _stopPolling();
        if (next.status.isTerminal) _onTerminal();
      case Ignored():
        break; // already logged by the reducer
      case NeedsResync():
        unawaited(refresh());
    }
  }

  void _onSocketStatus(SocketStatus s) {
    state = state.copyWith(socket: s);
    if (s == SocketStatus.reconnecting) _dropped = true;
    if (s == SocketStatus.connected && _dropped) {
      _dropped = false;
      // Events may have been missed while offline → re-sync from the server.
      unawaited(refresh());
    }
  }

  // ------------------------------------------------------- REST re-sync

  /// Fetches the ride from the API and reconciles local state with it.
  Future<void> refresh() async {
    final local = state.ride;
    if (local == null || state.isRefreshing) return;
    state = state.copyWith(isRefreshing: true);
    try {
      final server = await ref.read(getRideUseCaseProvider)(local.id);
      _reconcile(server);
      state = state.copyWith(isRefreshing: false);
    } on Failure catch (f) {
      state = state.copyWith(
        isRefreshing: false,
        // Only surface hard errors; transient network noise is already shown
        // by the offline / reconnecting banners.
        failure: f.isRetryable ? state.failure : f,
      );
    }
  }

  /// The server is the source of truth, but never go backwards in time.
  void _reconcile(Ride server) {
    final local = state.ride;
    if (local == null || server.id != local.id) return;
    if (local.status.isTerminal) return; // terminal states are final
    if (server.seq < local.seq) return; // older snapshot than what we have

    final locationMoved = server.driverLocation != local.driverLocation;
    state = state.copyWith(
      ride: server,
      etaAnchor: server.etaSeconds != local.etaSeconds ? _now() : state.etaAnchor,
      // A REST position is fresh data, but if WS location events are not
      // arriving the stale flag stays until they do.
      lastLocationAt: state.locationStale ? state.lastLocationAt
          : (locationMoved ? _now() : state.lastLocationAt),
    );
    if (server.status.isTerminal) _onTerminal();
  }

  // --------------------------------------------------------------- stale

  void _checkStale() {
    final ride = state.ride;
    final last = state.lastLocationAt;
    if (ride == null || !ride.status.tracksDriver || last == null) return;
    final stale = _now().difference(last) > _tuning.staleAfter;
    if (stale && !state.locationStale) {
      state = state.copyWith(locationStale: true);
      _startPolling();
    }
  }

  void _startPolling() {
    _pollTimer?.cancel();
    unawaited(refresh());
    _pollTimer = Timer.periodic(_tuning.pollEvery, (_) => refresh());
  }

  void _stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  // -------------------------------------------------------------- cancel

  /// Rider cancels. The state machine blocks it locally for finished rides;
  /// if our view is stale and the server answers 409, we show that clearly
  /// and re-sync.
  Future<void> cancel() async {
    final ride = state.ride;
    if (ride == null || state.isCancelling) return;
    state = state.copyWith(isCancelling: true, failure: null);
    try {
      final updated = await ref.read(cancelRideUseCaseProvider)(ride);
      state = state.copyWith(ride: updated, isCancelling: false);
      if (updated.status.isTerminal) _onTerminal();
    } on ConflictFailure catch (f) {
      state = state.copyWith(isCancelling: false, failure: f);
      await refresh();
    } on Failure catch (f) {
      state = state.copyWith(isCancelling: false, failure: f);
    }
  }

  bool get canCancel {
    final r = state.ride;
    return r != null && RideStateMachine.canCancel(r.status) && !state.isCancelling;
  }

  // ------------------------------------------------------ app lifecycle

  /// App returned to foreground, or the network came back.
  Future<void> onForegroundOrOnline() async {
    final ride = state.ride;
    if (ride == null || ride.status.isTerminal) return;
    await _socket.reconnectNow();
    await refresh();
  }

  // ------------------------------------------------------------ internal

  void _onTerminal() {
    _stopTracking();
    ref.read(rideLocalStoreProvider).clear();
    unawaited(_socket.disconnect());
  }

  void _stopTracking() {
    _eventSub?.cancel();
    _statusSub?.cancel();
    _eventSub = null;
    _statusSub = null;
    _staleTimer?.cancel();
    _staleTimer = null;
    _stopPolling();
  }
}

final activeRideProvider =
    NotifierProvider<ActiveRideNotifier, ActiveRideState>(ActiveRideNotifier.new);
