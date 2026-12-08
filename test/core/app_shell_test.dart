import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/app.dart';
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/core/utils/geo.dart';
import 'package:ride_hailing_app/core/storage/token_storage.dart';
import 'package:ride_hailing_app/features/auth/domain/auth_repository.dart';
import 'package:ride_hailing_app/features/auth/domain/auth_session.dart';
import 'package:ride_hailing_app/features/auth/presentation/auth_providers.dart';
import 'package:ride_hailing_app/features/booking/domain/booking_repository.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_di.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_repository.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_di.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_providers.dart';
import 'package:ride_hailing_app/services/connectivity_service.dart';
import 'package:ride_hailing_app/services/websocket_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fake_connectivity.dart';
import '../fake_socket.dart';
import '../fixtures.dart';

class MockAuthRepo extends Mock implements AuthRepository {}

class MockRideRepo extends Mock implements RideRepository {}

class MockBookingRepo extends Mock implements BookingRepository {}

void main() {
  setUpAll(() => registerFallbackValue(const LatLng(0, 0)));
  late FakeConnectivity connectivity;
  late FakeChannels channels;
  late MockRideRepo rides;
  late ProviderContainer container;

  Future<void> boot(WidgetTester tester,
      {String? storedRideId, RideStatus? serverStatus}) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues(
        {'active_ride_id': ?storedRideId});
    final prefs = await SharedPreferences.getInstance();
    connectivity = FakeConnectivity();
    channels = FakeChannels();
    rides = MockRideRepo();
    if (serverStatus != null) {
      when(() => rides.getRide('ride_1')).thenAnswer((_) async =>
          makeRide(serverStatus, seq: 8, etaSeconds: 40));
    }
    final auth = MockAuthRepo();
    when(() => auth.restoreSession()).thenAnswer(
        (_) async => const AuthSession(token: 't', userId: 'u', name: 'Sam'));
    final booking = MockBookingRepo();
    when(() => booking.nearbyDrivers(any(), category: any(named: 'category')))
        .thenAnswer((_) async => []);

    container = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
      splashMinDurationProvider.overrideWithValue(Duration.zero),
      connectivityServiceProvider.overrideWithValue(connectivity),
      authRepositoryProvider.overrideWithValue(auth),
      rideRepositoryProvider.overrideWithValue(rides),
      bookingRepositoryProvider.overrideWithValue(booking),
      rideSocketServiceProvider.overrideWith((ref) {
        final s = RideSocketService(
            channelFactory: channels.factory,
            backoff: (_) => const Duration(seconds: 1));
        ref.onDispose(s.dispose);
        return s;
      }),
    ]);
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: const RideApp()));
    await tester.pump(const Duration(milliseconds: 10)); // fires 0-duration timers
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 10));
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await tester.pump();
  }

  testWidgets('offline banner appears when the connection drops and goes away '
      'when it returns', (tester) async {
    await boot(tester);
    expect(find.byKey(const Key('offline_banner')), findsNothing);

    connectivity.set(false);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('offline_banner')), findsOneWidget);

    connectivity.set(true);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('offline_banner')), findsNothing);
    await tester.pump(const Duration(seconds: 3)); // let the "Back online" snackbar end
    await finish(tester);
  });

  testWidgets('returning from background reconnects the socket and refreshes '
      'the ride from the API', (tester) async {
    await boot(tester);
    when(() => rides.getRide('ride_1'))
        .thenAnswer((_) async => makeRide(RideStatus.driverArriving, seq: 4));

    container
        .read(activeRideProvider.notifier)
        .start(makeRide(RideStatus.driverArriving, seq: 3, etaSeconds: 60));
    await tester.pump();
    await tester.pump();
    final sockets = channels.created.length;
    clearInteractions(rides);

    for (final s in const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    // Socket futures need the real event loop, not the fake test clock.
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();

    expect(channels.created.length, sockets + 1, reason: 'WS reconnected');
    verify(() => rides.getRide('ride_1')).called(1);
    expect(container.read(activeRideProvider).ride!.seq, 4);
    await finish(tester);
  });

  testWidgets('an in-progress ride is restored after an app restart',
      (tester) async {
    await boot(tester, storedRideId: 'ride_1', serverStatus: RideStatus.inProgress);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('On your way to Burj Khalifa'), findsOneWidget,
        reason: 'landed straight on live tracking');
    await finish(tester);
  });
}
