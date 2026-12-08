import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/core/utils/geo.dart';
import 'package:ride_hailing_app/features/ride/domain/ride.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_repository.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_di.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_providers.dart';
import 'package:ride_hailing_app/services/websocket_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fake_socket.dart';
import '../../fixtures.dart';

class MockRideRepository extends Mock implements RideRepository {}

Future<void> settle([int ms = 15]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

void main() {
  late MockRideRepository repo;
  late FakeChannels channels;
  late ProviderContainer container;
  late SharedPreferences prefs;

  ActiveRideNotifier notifier() => container.read(activeRideProvider.notifier);
  Ride? ride() => container.read(activeRideProvider).ride;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = MockRideRepository();
    channels = FakeChannels();
    container = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      rideRepositoryProvider.overrideWithValue(repo),
      rideSocketServiceProvider.overrideWith((ref) {
        final s = RideSocketService(
            channelFactory: channels.factory,
            backoff: (_) => const Duration(milliseconds: 10));
        ref.onDispose(s.dispose);
        return s;
      }),
      rideTuningProvider.overrideWithValue(const RideTuning(
        staleAfter: Duration(milliseconds: 120),
        checkEvery: Duration(milliseconds: 20),
        pollEvery: Duration(milliseconds: 60),
      )),
    ]);
    addTearDown(container.dispose);
    // Keep the notifier alive for the whole test.
    container.listen(activeRideProvider, (_, _) {});
  });

  Future<void> startRide(Ride r) async {
    notifier().start(r);
    await settle();
  }

  test('start() persists the ride id and connects the socket', () async {
    await startRide(makeRide(RideStatus.requested));
    expect(prefs.getString('active_ride_id'), 'ride_1');
    expect(channels.created, hasLength(1));
    expect(container.read(activeRideProvider).socket, SocketStatus.connected);
  });

  test('walks the whole lifecycle from WebSocket events', () async {
    await startRide(makeRide(RideStatus.requested));
    final ch = channels.last;

    ch.push(statusEv('searching', 1));
    await settle();
    expect(ride()!.status, RideStatus.searching);

    ch.push(assignedEv(2));
    await settle();
    expect(ride()!.status, RideStatus.driverAssigned);
    expect(ride()!.driver!.name, 'Ahmed K.');

    ch.push(statusEv('driver_arriving', 3));
    ch.push(locEv(4, 25.19, 55.27, eta: 20));
    await settle();
    expect(ride()!.status, RideStatus.driverArriving);
    expect(ride()!.driverLocation!.lat, 25.19);
    expect(ride()!.etaSeconds, 20);

    ch.push(statusEv('in_progress', 5));
    await settle();
    expect(ride()!.status, RideStatus.inProgress);

    ch.push(ev('ride_completed', 6,
        {'final_fare': 27.5, 'distance_km': 6.1, 'duration_minutes': 12}));
    await settle();
    expect(ride()!.status, RideStatus.completed);
    expect(ride()!.finalFare, 27.5);
    expect(prefs.getString('active_ride_id'), isNull,
        reason: 'finished rides are no longer restorable');
  });

  test('duplicate, stale and invalid events are ignored', () async {
    await startRide(makeRide(RideStatus.searching, seq: 1));
    final ch = channels.last;

    ch.push(assignedEv(2));
    ch.push(assignedEv(2)); // duplicate
    ch.push(statusEv('searching', 1)); // stale
    await settle();
    expect(ride()!.status, RideStatus.driverAssigned);
    expect(ride()!.seq, 2);

    ch.push(statusEv('completed', 3)); // invalid jump
    ch.push('not json at all'); // garbage frame must not crash anything
    await settle();
    expect(ride()!.status, RideStatus.driverAssigned);
    expect(ride()!.seq, 2);
    expect(container.read(activeRideProvider).socket, SocketStatus.connected);
  });

  test('a sequence gap triggers a REST re-sync', () async {
    await startRide(makeRide(RideStatus.searching, seq: 1));
    final server = makeRide(RideStatus.driverArriving, seq: 4);
    when(() => repo.getRide('ride_1')).thenAnswer((_) async => server);

    channels.last.push(statusEv('in_progress', 4)); // missed 2 and 3
    await settle();

    verify(() => repo.getRide('ride_1')).called(1);
    expect(ride()!.status, RideStatus.driverArriving);
    expect(ride()!.seq, 4);
  });

  test('reconnects with backoff after a drop, then re-syncs via GET', () async {
    await startRide(makeRide(RideStatus.driverArriving, seq: 3));
    when(() => repo.getRide('ride_1')).thenAnswer(
        (_) async => makeRide(RideStatus.inProgress, seq: 5));

    channels.last.drop();
    await settle(5);
    expect(container.read(activeRideProvider).socket, SocketStatus.reconnecting);
    await settle(60);

    expect(channels.created.length, greaterThanOrEqualTo(2));
    expect(container.read(activeRideProvider).socket, SocketStatus.connected);
    verify(() => repo.getRide('ride_1')).called(1);
    expect(ride()!.status, RideStatus.inProgress, reason: 'caught up via REST');
  });

  test('keeps retrying while the server is unreachable', () async {
    await startRide(makeRide(RideStatus.driverArriving, seq: 3));
    when(() => repo.getRide(any())).thenAnswer((_) async => makeRide(RideStatus.driverArriving, seq: 3));
    channels.failConnect = true;
    channels.last.drop();
    await settle(80);
    expect(channels.created.length, greaterThan(3));
    expect(container.read(activeRideProvider).socket, SocketStatus.reconnecting);

    channels.failConnect = false;
    await settle(60);
    expect(container.read(activeRideProvider).socket, SocketStatus.connected);
  });

  test('stale location → flag + REST fallback polling; WS update clears it',
      () async {
    await startRide(makeRide(RideStatus.driverArriving, seq: 3));
    when(() => repo.getRide('ride_1')).thenAnswer((_) async => makeRide(
        RideStatus.driverArriving,
        seq: 3,
        driverLocation: const LatLng(25.2, 55.3)));

    expect(container.read(activeRideProvider).locationStale, isFalse);
    await settle(300); // no location events for > staleAfter
    final s = container.read(activeRideProvider);
    expect(s.locationStale, isTrue);
    verify(() => repo.getRide('ride_1')).called(greaterThanOrEqualTo(2));
    expect(s.ride!.driverLocation!.lat, 25.2, reason: 'REST fallback moved marker');

    channels.last.push(locEv(4, 25.21, 55.31));
    await settle();
    expect(container.read(activeRideProvider).locationStale, isFalse);
  });

  group('cancel', () {
    test('cancels an active ride', () async {
      await startRide(makeRide(RideStatus.searching, seq: 1));
      when(() => repo.cancelRide('ride_1'))
          .thenAnswer((_) async => makeRide(RideStatus.cancelled, seq: 2));
      await notifier().cancel();
      expect(ride()!.status, RideStatus.cancelled);
      expect(prefs.getString('active_ride_id'), isNull);
    });

    test('cancelling a completed ride is blocked by the state machine',
        () async {
      await startRide(makeRide(RideStatus.completed, seq: 9));
      await notifier().cancel();
      final s = container.read(activeRideProvider);
      expect(s.failure, isA<InvalidStateFailure>());
      verifyNever(() => repo.cancelRide(any()));
    });

    test('server 409 is surfaced clearly and triggers a re-sync', () async {
      // Our view is stale: we think it is in progress, server says completed.
      await startRide(makeRide(RideStatus.inProgress, seq: 5));
      when(() => repo.cancelRide('ride_1')).thenThrow(
          const ConflictFailure('Ride is already completed',
              code: 'ride_not_cancellable'));
      when(() => repo.getRide('ride_1'))
          .thenAnswer((_) async => makeRide(RideStatus.completed, seq: 6));

      await notifier().cancel();

      final s = container.read(activeRideProvider);
      expect(s.failure, isA<ConflictFailure>());
      expect(s.failure!.message, 'Ride is already completed');
      expect(s.ride!.status, RideStatus.completed, reason: 're-synced');
      expect(s.isCancelling, isFalse);
    });

    test('double tap on cancel sends one request', () async {
      await startRide(makeRide(RideStatus.searching, seq: 1));
      final gate = Completer<Ride>();
      when(() => repo.cancelRide('ride_1')).thenAnswer((_) => gate.future);
      final a = notifier().cancel();
      final b = notifier().cancel();
      gate.complete(makeRide(RideStatus.cancelled, seq: 2));
      await Future.wait([a, b]);
      verify(() => repo.cancelRide('ride_1')).called(1);
    });
  });

  group('restore after restart', () {
    test('restores an in-progress ride', () async {
      await prefs.setString('active_ride_id', 'ride_1');
      when(() => repo.getRide('ride_1'))
          .thenAnswer((_) async => makeRide(RideStatus.inProgress, seq: 7));
      await notifier().restore();
      await settle();
      expect(ride()!.status, RideStatus.inProgress);
      expect(channels.created, isNotEmpty, reason: 'socket reconnected');
    });

    test('drops a finished ride', () async {
      await prefs.setString('active_ride_id', 'ride_1');
      when(() => repo.getRide('ride_1'))
          .thenAnswer((_) async => makeRide(RideStatus.completed, seq: 9));
      await notifier().restore();
      expect(ride(), isNull);
      expect(prefs.getString('active_ride_id'), isNull);
    });

    test('forgets a ride the server no longer knows (404)', () async {
      await prefs.setString('active_ride_id', 'ride_1');
      when(() => repo.getRide('ride_1')).thenThrow(const NotFoundFailure());
      await notifier().restore();
      expect(prefs.getString('active_ride_id'), isNull);
    });

    test('keeps the id when offline so it can retry later', () async {
      await prefs.setString('active_ride_id', 'ride_1');
      when(() => repo.getRide('ride_1')).thenThrow(const NetworkFailure());
      await notifier().restore();
      expect(ride(), isNull);
      expect(prefs.getString('active_ride_id'), 'ride_1');
    });
  });

  test('app resume reconnects the socket and refreshes from the API',
      () async {
    await startRide(makeRide(RideStatus.driverArriving, seq: 3));
    when(() => repo.getRide('ride_1'))
        .thenAnswer((_) async => makeRide(RideStatus.inProgress, seq: 6));
    final before = channels.created.length;

    await notifier().onForegroundOrOnline();
    await settle();

    expect(channels.created.length, before + 1);
    verify(() => repo.getRide('ride_1')).called(1);
    expect(ride()!.status, RideStatus.inProgress);
  });
}
