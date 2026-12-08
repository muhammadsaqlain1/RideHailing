import 'dart:async';
import 'dart:math' as math;

import 'package:web_socket_channel/web_socket_channel.dart';

import '../core/utils/logger.dart';
import '../features/ride/data/ride_event_parser.dart';
import '../features/ride/domain/ride_event.dart';

enum SocketStatus { disconnected, connecting, connected, reconnecting }

typedef ChannelFactory = WebSocketChannel Function(String rideId);

/// Exponential backoff: 1s, 2s, 4s ... capped at 15s.
Duration defaultBackoff(int attempt) =>
    Duration(milliseconds: math.min(15000, 1000 * math.pow(2, attempt - 1).toInt()));

/// Ride event socket with automatic reconnect.
///
/// Emits parsed [RideEvent]s and [SocketStatus] changes. After a drop it keeps
/// retrying with backoff until [disconnect] is called; the consumer decides
/// what to do on re-connection (the ride notifier re-syncs via REST).
class RideSocketService {
  RideSocketService({
    required ChannelFactory channelFactory,
    Duration Function(int attempt)? backoff,
  })  : _factory = channelFactory,
        _backoff = backoff ?? defaultBackoff;

  final ChannelFactory _factory;
  final Duration Function(int attempt) _backoff;

  final _events = StreamController<RideEvent>.broadcast();
  final _status = StreamController<SocketStatus>.broadcast();

  SocketStatus _current = SocketStatus.disconnected;
  String? _rideId;
  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _sub;
  Timer? _retryTimer;
  int _attempt = 0;
  bool _hadConnection = false;

  Stream<RideEvent> get events => _events.stream;
  Stream<SocketStatus> get status => _status.stream;
  SocketStatus get current => _current;

  /// Starts (or restarts) the connection for [rideId].
  Future<void> connect(String rideId) async {
    await _teardown();
    _rideId = rideId;
    _attempt = 0;
    _hadConnection = false;
    await _open();
  }

  /// Forces an immediate reconnect attempt (app resumed, network back).
  Future<void> reconnectNow() async {
    final id = _rideId;
    if (id == null) return;
    _retryTimer?.cancel();
    await _closeChannel();
    _attempt = 0;
    await _open();
  }

  Future<void> disconnect() async {
    _rideId = null;
    await _teardown();
    _setStatus(SocketStatus.disconnected);
  }

  Future<void> dispose() async {
    await disconnect();
    await _events.close();
    await _status.close();
  }

  // ---------------------------------------------------------------------

  Future<void> _open() async {
    final id = _rideId;
    if (id == null) return;
    _setStatus(_hadConnection ? SocketStatus.reconnecting : SocketStatus.connecting);

    final WebSocketChannel channel;
    try {
      channel = _factory(id);
    } catch (e) {
      appLog('socket factory failed: $e', name: 'ws');
      return _scheduleRetry();
    }
    _channel = channel;
    try {
      await channel.ready;
    } catch (e) {
      appLog('socket connect failed: $e', name: 'ws');
      if (_channel == channel) _scheduleRetry();
      return;
    }
    if (_channel != channel || _rideId != id) {
      await channel.sink.close();
      return;
    }
    _attempt = 0;
    _hadConnection = true;
    _setStatus(SocketStatus.connected);
    _sub = channel.stream.listen(
      _onData,
      onError: (Object e) => _onClosed(channel),
      onDone: () => _onClosed(channel),
    );
  }

  void _onData(dynamic raw) {
    try {
      _events.add(parseRideEvent(raw));
    } on FormatException catch (e) {
      // Malformed frames must never take the socket (or the app) down.
      appLog('dropped malformed event: ${e.message}', name: 'ws');
    }
  }

  void _onClosed(WebSocketChannel channel) {
    if (_channel != channel || _rideId == null) return;
    appLog('socket closed, will reconnect', name: 'ws');
    _sub?.cancel();
    _sub = null;
    _channel = null;
    _scheduleRetry();
  }

  void _scheduleRetry() {
    if (_rideId == null) return;
    _attempt++;
    _setStatus(SocketStatus.reconnecting);
    _retryTimer?.cancel();
    _retryTimer = Timer(_backoff(_attempt), _open);
  }

  Future<void> _closeChannel() async {
    await _sub?.cancel();
    _sub = null;
    final ch = _channel;
    _channel = null;
    // Do not await: a real close handshake can take seconds and we want to
    // reconnect immediately.
    unawaited(ch?.sink.close().catchError((_) {}) ?? Future<void>.value());
  }

  Future<void> _teardown() async {
    _retryTimer?.cancel();
    _retryTimer = null;
    await _closeChannel();
  }

  void _setStatus(SocketStatus s) {
    if (_current == s) return;
    _current = s;
    if (!_status.isClosed) _status.add(s);
  }
}
