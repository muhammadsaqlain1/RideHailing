import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_repository.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_di.dart';
import 'package:ride_hailing_app/features/ride/presentation/ride_providers.dart';
import 'package:ride_hailing_app/features/ride/presentation/screens/searching_screen.dart';
import 'package:ride_hailing_app/features/ride/presentation/screens/tracking_screen.dart';
import 'package:ride_hailing_app/services/websocket_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../fake_socket.dart';
import '../../fixtures.dart';

class MockRideRepository extends Mock implements RideRepository {}

Future<void> finish(WidgetTester tester, ProviderContainer c) async {
  await tester.pumpWidget(const SizedBox()); // unmount first
  c.dispose(); // cancels notifier timers before the test ends
  await tester.pump();
}

void main() {
  late FakeChannels channels;
  late MockRideRepository repo;

  Future<ProviderContainer> pump(WidgetTester tester, Widget screen) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    channels = FakeChannels();
    repo = MockRideRepository();
    final container = ProviderContainer(overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      rideRepositoryProvider.overrideWithValue(repo),
      rideSocketServiceProvider.overrideWith((ref) {
        final s = RideSocketService(
            channelFactory: channels.factory,
            backoff: (_) => const Duration(seconds: 1));
        ref.onDispose(s.dispose);
        return s;
      }),
    ]);
    addTearDown(container.dispose);
    container.read(activeRideProvider); // create notifier
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: MaterialApp(home: screen)));
    return container;
  }

  testWidgets('tracking screen reacts live to status + location events',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final container = await pump(tester, const TrackingScreen());
    container
        .read(activeRideProvider.notifier)
        .start(makeRide(RideStatus.driverArriving, seq: 3, etaSeconds: 90));
    await tester.pump();
    await tester.pump();

    // driver_arriving: info banner, driver card, ETA, cancel allowed.
    expect(find.text('Your driver is on the way'), findsOneWidget);
    expect(find.text('Ahmed K.'), findsOneWidget);
    expect(find.byKey(const Key('driver_plate')), findsOneWidget);
    expect(find.text('1:30'), findsOneWidget);
    expect(find.byKey(const Key('cancel_ride')), findsOneWidget);

    // A location event updates the ETA live.
    channels.last.push(locEv(4, 25.19, 55.27, eta: 45));
    await tester.pump();
    await tester.pump();
    expect(find.text('0:45'), findsOneWidget);

    // Status event: trip starts → banner flips, cancel disappears.
    channels.last.push(statusEv('in_progress', 5));
    await tester.pump();
    await tester.pump();
    expect(find.text('On your way to Burj Khalifa'), findsOneWidget);
    expect(find.text('Your driver is on the way'), findsNothing);
    expect(find.byKey(const Key('cancel_ride')), findsNothing);
    expect(container.read(activeRideProvider).ride!.status,
        RideStatus.inProgress);
    await finish(tester, container);
  });

  testWidgets('shows reconnecting banner when the socket drops',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final container = await pump(tester, const TrackingScreen());
    when(() => repo.getRide(any()))
        .thenAnswer((_) async => makeRide(RideStatus.driverArriving, seq: 3));
    container
        .read(activeRideProvider.notifier)
        .start(makeRide(RideStatus.driverArriving, seq: 3, etaSeconds: 60));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('banner_reconnecting')), findsNothing);

    channels.last.drop();
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('banner_reconnecting')), findsOneWidget);

    await tester.pump(const Duration(seconds: 2)); // backoff → reconnected
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('banner_reconnecting')), findsNothing);
    await finish(tester, container);
  });

  testWidgets('back button asks to cancel instead of leaving the ride',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final container = await pump(
        tester,
        // A page underneath so there is something to pop to.
        Builder(builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const SearchingScreen())),
                child: const Text('open'),
              ),
            )));
    container
        .read(activeRideProvider.notifier)
        .start(makeRide(RideStatus.searching, seq: 1));
    await tester.tap(find.text('open'));
    await tester.pump(); // (radar animation never settles, so no pumpAndSettle)
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Finding your driver…'), findsOneWidget);

    await tester.binding.handlePopRoute(); // system back
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Cancel this ride?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('keep_ride')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Finding your driver…'), findsOneWidget,
        reason: 'still on the searching screen');
    await finish(tester, container);
  });
}
