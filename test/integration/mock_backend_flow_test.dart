import 'dart:async';


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/core/config/env.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/core/network/network_providers.dart';
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/core/storage/token_storage.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_providers.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_state.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_di.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_providers.dart';
import 'package:ride_hailing_app/mock/mock_controls.dart';
import 'package:ride_hailing_app/mock/mock_ride_engine.dart';
import 'package:ride_hailing_app/services/connectivity_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fake_connectivity.dart';
import '../fixtures.dart';

/// Drives the REAL notifiers + Dio stack + mock backend + mock WebSocket,
/// entirely in memory (no network), with the simulator sped up.
void main() {
  late ProviderContainer container;
  late MockControls controls;
  late MockRideEngine engine;
  late FakeConnectivity connectivity;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    controls = MockControls()..latency = Duration.zero;
    engine = MockRideEngine(
        controls: controls, stepDelay: const Duration(milliseconds: 12));
    connectivity = FakeConnectivity();
    container = ProviderContainer(overrides: [
      envProvider.overrideWithValue(
          const Env(baseUrl: 'https://mock.test', wsUrl: 'wss://mock.test', useMock: true)),
      sharedPreferencesProvider.overrideWithValue(prefs),
      tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()..write('tok')),
      mockControlsProvider.overrideWithValue(controls),
      mockEngineProvider.overrideWithValue(engine),
      retryBaseDelayProvider.overrideWithValue(const Duration(milliseconds: 1)),
      connectivityServiceProvider.overrideWithValue(connectivity),
      rideTuningProvider.overrideWithValue(const RideTuning(
        staleAfter: Duration(milliseconds: 150),
        checkEvery: Duration(milliseconds: 30),
        pollEvery: Duration(milliseconds: 60),
      )),
    ]);
    addTearDown(() {
      container.dispose();
      engine.dispose();
    });
    container.listen(activeRideProvider, (_, _) {});
    container.listen(bookingProvider, (_, _) {});
  });

  Future<void> waitFor(bool Function() cond,
      {Duration timeout = const Duration(seconds: 6), String? what}) async {
    final end = DateTime.now().add(timeout);
    while (!cond()) {
      if (DateTime.now().isAfter(end)) fail('timed out waiting for ${what ?? 'condition'}');
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
  }

  Future<void> prepareBooking() async {
    final n = container.read(bookingProvider.notifier);
    n.setDestination(kDestination);
    await n.loadEstimates();
    expect(container.read(bookingProvider).estimates!.hasValue, isTrue);
  }

  RideStatus? status() => container.read(activeRideProvider).ride?.status;

  test('happy path: book → search → assigned → arriving → trip → completed',
      () async {
    await prepareBooking();
    final seen = <RideStatus>[];
    container.listen(activeRideProvider.select((s) => s.ride?.status), (_, n) {
      if (n != null && (seen.isEmpty || seen.last != n)) seen.add(n);
    });

    await container.read(bookingProvider.notifier).book();
    await waitFor(() => status() == RideStatus.completed, what: 'completion');

    expect(seen, [
      RideStatus.requested,
      RideStatus.searching,
      RideStatus.driverAssigned,
      RideStatus.driverArriving,
      RideStatus.inProgress,
      RideStatus.completed,
    ]);
    final ride = container.read(activeRideProvider).ride!;
    expect(ride.finalFare, container.read(bookingProvider).selectedEstimate!.fare);
    expect(ride.driver, isNotNull);
    expect(engine.rideCount, 1);
  });

  group('edge 1+2: duplicate bookings', () {
    test('lost response + automatic retry ⇒ still exactly ONE ride', () async {
      await prepareBooking();
      controls.dropNextCreateResponse = true; // server creates, reply is lost

      await container.read(bookingProvider.notifier).book();

      expect(container.read(bookingProvider).submission, SubmissionStatus.success);
      expect(engine.rideCount, 1, reason: 'idempotency key de-duplicated the retry');
    });

    test('internet lost during booking → failure, then safe retry with same key',
        () async {
      await prepareBooking();
      final n = container.read(bookingProvider.notifier);
      controls.offline = true;

      await n.book();
      var s = container.read(bookingProvider);
      expect(s.submission, SubmissionStatus.failed);
      expect(s.submitFailure, isA<NetworkFailure>());
      expect(engine.rideCount, 0);
      final key = s.idempotencyKey;
      expect(key, isNotNull);

      controls.offline = false;
      await n.book();
      s = container.read(bookingProvider);
      expect(s.submission, SubmissionStatus.success);
      expect(s.idempotencyKey, key, reason: 'same key reused');
      expect(engine.rideCount, 1);
    });

    test('connectivity coming back retries the failed booking automatically',
        () async {
      await prepareBooking();
      connectivity.set(false);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      controls.offline = true;
      await container.read(bookingProvider.notifier).book();
      expect(container.read(bookingProvider).submission, SubmissionStatus.failed);

      controls.offline = false;
      connectivity.set(true);
      await waitFor(
          () => container.read(bookingProvider).submission == SubmissionStatus.success,
          what: 'auto retry');
      expect(engine.rideCount, 1);
    });

    test('rapid parallel taps create one ride', () async {
      await prepareBooking();
      final n = container.read(bookingProvider.notifier);
      await Future.wait([n.book(), n.book(), n.book(), n.book()]);
      expect(engine.rideCount, 1);
    });
  });

  group('edge 3: driver cancels after accepting', () {
    test('user is told, and can rebook with a fresh request', () async {
      await prepareBooking();
      controls.driverCancelsNext = true;
      await container.read(bookingProvider.notifier).book();
      await waitFor(() => status() == RideStatus.driverCancelled, what: 'driver cancel');
      final first = container.read(activeRideProvider).ride!;
      expect(first.cancelReason, isNotEmpty);

      await container.read(bookingProvider.notifier).rebookFrom(first);
      await waitFor(() => container.read(activeRideProvider).ride!.id != first.id,
          what: 'new ride');
      expect(engine.rideCount, 2);
      await waitFor(() => status() == RideStatus.completed, what: 'second ride completes');
    });
  });

  group('edge 4: stale driver location', () {
    test('flags stale + REST fallback keeps the marker moving', () async {
      await prepareBooking();
      controls.suppressLocation = true; // WS location events stop
      await container.read(bookingProvider.notifier).book();
      await waitFor(() => status() == RideStatus.driverArriving, what: 'arriving');
      final startLoc = container.read(activeRideProvider).ride!.driverLocation;

      await waitFor(() => container.read(activeRideProvider).locationStale,
          what: 'stale flag');
      await waitFor(
          () => container.read(activeRideProvider).ride!.driverLocation != startLoc,
          what: 'REST poll moved the marker');

      controls.suppressLocation = false; // WS recovers → flag clears
      await waitFor(() => !container.read(activeRideProvider).locationStale,
          what: 'stale cleared');
    });
  });

  group('edge 5: background / WebSocket loss', () {
    test('dropped socket reconnects and re-syncs to the latest state', () async {
      await prepareBooking();
      await container.read(bookingProvider.notifier).book();
      await waitFor(() => status() == RideStatus.driverArriving, what: 'arriving');

      engine.dropConnections();
      await waitFor(() => container.read(activeRideProvider).ride != null);
      // Reconnect uses real 1s backoff; speed up by forcing "app resumed".
      await container.read(activeRideProvider.notifier).onForegroundOrOnline();
      await waitFor(() => status() == RideStatus.completed, what: 'completion after resync');
    });
  });

  group('edge 6: unexpected API responses', () {
    test('bad JSON → ParsingFailure', () async {
      controls.badJsonNext = 1;
      final n = container.read(bookingProvider.notifier)..setDestination(kDestination);
      unawaited(n.loadEstimates());
      await waitFor(() => container.read(bookingProvider).estimates?.isLoading == false);
      final err = container.read(bookingProvider).estimates!.error;
      expect(err, isA<ParsingFailure>());
    });

    test('one 500 is retried transparently; four exhaust retries', () async {
      controls.fail500Next = 1;
      await prepareBooking(); // succeeds after retry

      container.read(bookingProvider.notifier).reset();
      controls.fail500Next = 4;
      final n = container.read(bookingProvider.notifier);
      n.setDestination(kDestination);
      await n.loadEstimates();
      expect(container.read(bookingProvider).estimates!.error, isA<ServerFailure>());
    });

    test('timeouts surface as TimeoutFailure', () async {
      controls.timeoutNext = 4;
      final n = container.read(bookingProvider.notifier);
      n.setDestination(kDestination);
      await n.loadEstimates();
      expect(container.read(bookingProvider).estimates!.error, isA<TimeoutFailure>());
    });

    test('unknown ride id → NotFoundFailure', () async {
      expect(container.read(getRideUseCaseProvider)('nope'),
          throwsA(isA<NotFoundFailure>()));
    });

    test('missing token → UnauthorizedFailure', () async {
      final c2 = ProviderContainer(overrides: [
        envProvider.overrideWithValue(
            const Env(baseUrl: 'https://mock.test', wsUrl: 'w', useMock: true)),
        tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
        mockControlsProvider.overrideWithValue(controls),
        mockEngineProvider.overrideWithValue(engine),
      ]);
      addTearDown(c2.dispose);
      await expectLater(c2.read(getRideUseCaseProvider)('x'),
          throwsA(isA<UnauthorizedFailure>()));
    });
  });

  group('edge 7: cancelling a completed ride', () {
    test('state machine blocks it locally; server answers 409 if asked anyway',
        () async {
      await prepareBooking();
      await container.read(bookingProvider.notifier).book();
      await waitFor(() => status() == RideStatus.completed, what: 'completion');
      final ride = container.read(activeRideProvider).ride!;

      // 1) client-side guard
      await container.read(activeRideProvider.notifier).cancel();
      expect(container.read(activeRideProvider).failure, isA<InvalidStateFailure>());

      // 2) server-side guard (bypassing the client guard)
      await expectLater(
        container.read(rideRepositoryProvider).cancelRide(ride.id),
        throwsA(isA<ConflictFailure>()
            .having((f) => f.code, 'code', 'ride_not_cancellable')),
      );
    });
  });

  test('persisted ride id lets a fresh container restore an active ride',
      () async {
    await prepareBooking();
    await container.read(bookingProvider.notifier).book();
    await waitFor(() => status() == RideStatus.driverArriving, what: 'arriving');
    final id = container.read(activeRideProvider).ride!.id;

    // "App restart": new container, same prefs + same (surviving) server.
    final prefs = container.read(sharedPreferencesProvider);
    final c2 = ProviderContainer(overrides: [
      envProvider.overrideWithValue(
          const Env(baseUrl: 'https://mock.test', wsUrl: 'w', useMock: true)),
      sharedPreferencesProvider.overrideWithValue(prefs),
      tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()..write('tok')),
      mockControlsProvider.overrideWithValue(controls),
      mockEngineProvider.overrideWithValue(engine),
      retryBaseDelayProvider.overrideWithValue(const Duration(milliseconds: 1)),
      connectivityServiceProvider.overrideWithValue(FakeConnectivity()),
    ]);
    addTearDown(c2.dispose);
    c2.listen(activeRideProvider, (_, _) {});
    await c2.read(activeRideProvider.notifier).restore();

    expect(c2.read(activeRideProvider).ride!.id, id);
    await waitFor(() => c2.read(activeRideProvider).ride!.status == RideStatus.completed,
        what: 'restored ride keeps tracking to the end');
  });
}
