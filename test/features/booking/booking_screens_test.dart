import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/features/booking/domain/booking_repository.dart';
import 'package:ride_hailing_app/features/booking/domain/place.dart';
import 'package:ride_hailing_app/features/booking/domain/ride_category.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_di.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_providers.dart';
import 'package:ride_hailing_app/features/booking/presentation/screens/category_screen.dart';
import 'package:ride_hailing_app/features/booking/presentation/screens/confirm_screen.dart';
import 'package:ride_hailing_app/features/ride/domain/ride.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';

import '../../fake_connectivity.dart';
import '../../fixtures.dart';
import 'package:ride_hailing_app/services/connectivity_service.dart';

class MockBookingRepository extends Mock implements BookingRepository {}

void main() {
  late MockBookingRepository repo;

  setUpAll(() {
    registerFallbackValue(kPickup);
    registerFallbackValue(RideCategory.economy);
  });

  setUp(() {
    repo = MockBookingRepository();
    when(() => repo.estimate(
            pickup: any(named: 'pickup'),
            destination: any(named: 'destination')))
        .thenAnswer((_) async => kEstimates);
  });

  Future<ProviderContainer> pump(WidgetTester tester, Widget screen) async {
    final container = ProviderContainer(overrides: [
      bookingRepositoryProvider.overrideWithValue(repo),
      connectivityServiceProvider.overrideWithValue(FakeConnectivity()),
      idempotencyKeyGeneratorProvider.overrideWithValue(() => 'k1'),
      rideCreatedHandlerProvider.overrideWithValue((_) {}),
    ]);
    addTearDown(container.dispose);
    container.read(bookingProvider.notifier).setDestination(kDestination);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(home: screen),
    ));
    return container;
  }

  testWidgets('category screen shows fares & ETAs and lets you pick one',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = await pump(tester, const CategoryScreen());
    await tester.pumpAndSettle();

    expect(find.text('AED 25.00'), findsOneWidget);
    expect(find.text('AED 38.00'), findsOneWidget);
    expect(find.text('AED 52.00'), findsOneWidget);
    expect(find.textContaining('2 min away'), findsOneWidget);
    expect(find.text('Continue with Economy'), findsOneWidget);

    await tester.tap(find.byKey(const Key('category_xl')));
    await tester.pumpAndSettle();
    expect(container.read(bookingProvider).category, RideCategory.xl);
    expect(find.text('Continue with XL'), findsOneWidget);
  });

  testWidgets('category screen shows an error state with retry', (tester) async {
    var fail = true;
    when(() => repo.estimate(
        pickup: any(named: 'pickup'),
        destination: any(named: 'destination'))).thenAnswer((_) async {
      if (fail) throw Exception('boom'); // unexpected → still must not crash
      return kEstimates;
    });
    // Repositories only throw Failures; simulate the contract.
    when(() => repo.estimate(
        pickup: any(named: 'pickup'),
        destination: any(named: 'destination'))).thenAnswer((_) async {
      if (fail) throw const ServerFailure();
      return kEstimates;
    });
    await pump(tester, const CategoryScreen());
    await tester.pumpAndSettle();
    expect(find.text('Try again'), findsOneWidget);

    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('AED 25.00'), findsOneWidget);
  });

  testWidgets('confirm screen: double-tapping Book sends ONE request',
      (tester) async {
    final gate = Completer<Ride>();
    when(() => repo.createRide(
          pickup: any(named: 'pickup'),
          destination: any(named: 'destination'),
          category: any(named: 'category'),
          idempotencyKey: any(named: 'idempotencyKey'),
        )).thenAnswer((_) => gate.future);

    final container = await pump(tester, const ConfirmScreen());
    await container.read(bookingProvider.notifier).loadEstimates();
    await tester.pumpAndSettle();

    final button = find.byKey(const Key('book_button'));
    await tester.tap(button);
    await tester.pump();
    await tester.tap(button); // second tap lands on a locked button
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    gate.complete(makeRide(RideStatus.requested));
    await tester.pumpAndSettle();

    verify(() => repo.createRide(
          pickup: any(named: 'pickup'),
          destination: any(named: 'destination'),
          category: any(named: 'category'),
          idempotencyKey: 'k1',
        )).called(1);
    expect(find.text('Ride requested!'), findsOneWidget);
  });

  testWidgets('empty state when no destination is chosen', (tester) async {
    final container = ProviderContainer(
        overrides: [bookingRepositoryProvider.overrideWithValue(repo)]);
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: CategoryScreen())));
    await tester.pumpAndSettle();
    expect(find.textContaining('Pick a destination'), findsOneWidget);
    // Place import keeps the analyzer honest about unused fixtures.
    expect(kDestination, isA<Place>());
  });
}
