import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/core/utils/geo.dart';
import 'package:ride_hailing_app/features/booking/domain/booking_repository.dart';
import 'package:ride_hailing_app/features/booking/domain/place.dart';
import 'package:ride_hailing_app/features/booking/domain/ride_category.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_di.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_providers.dart';
import 'package:ride_hailing_app/features/booking/presentation/booking_state.dart';
import 'package:ride_hailing_app/features/ride/domain/ride.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';

import '../../fake_connectivity.dart';
import '../../fixtures.dart';
import 'package:ride_hailing_app/services/connectivity_service.dart';

class MockBookingRepository extends Mock implements BookingRepository {}

void main() {
  late MockBookingRepository repo;
  late ProviderContainer container;
  var keyCounter = 0;
  final created = <Ride>[];

  setUpAll(() {
    registerFallbackValue(kPickup);
    registerFallbackValue(RideCategory.economy);
  });

  setUp(() {
    repo = MockBookingRepository();
    keyCounter = 0;
    created.clear();
    container = ProviderContainer(overrides: [
      bookingRepositoryProvider.overrideWithValue(repo),
      connectivityServiceProvider.overrideWithValue(FakeConnectivity()),
      idempotencyKeyGeneratorProvider.overrideWithValue(() => 'key-${++keyCounter}'),
      rideCreatedHandlerProvider.overrideWithValue(created.add),
    ]);
    addTearDown(container.dispose);
    when(() => repo.estimate(
        pickup: any(named: 'pickup'),
        destination: any(named: 'destination'))).thenAnswer((_) async => kEstimates);
  });

  Future<void> readyToBook() async {
    final n = container.read(bookingProvider.notifier);
    n.setDestination(kDestination);
    await n.loadEstimates();
  }

  Future<Ride> Function(Invocation) createAnswer(Ride r) =>
      (_) async => r;

  void stubCreate(Future<Ride> Function(Invocation) answer) =>
      when(() => repo.createRide(
            pickup: any(named: 'pickup'),
            destination: any(named: 'destination'),
            category: any(named: 'category'),
            idempotencyKey: any(named: 'idempotencyKey'),
          )).thenAnswer(answer);

  test('loads estimates and preselects the first category', () async {
    await readyToBook();
    final s = container.read(bookingProvider);
    expect(s.estimates!.value, kEstimates);
    expect(s.category, RideCategory.economy);
    expect(s.canBook, isTrue);
  });

  test('estimate failure is exposed as an AsyncError holding a Failure', () async {
    when(() => repo.estimate(
        pickup: any(named: 'pickup'),
        destination: any(named: 'destination'))).thenThrow(const ServerFailure());
    await readyToBook();
    final est = container.read(bookingProvider).estimates!;
    expect(est.hasError, isTrue);
    expect(est.error, isA<ServerFailure>());
  });

  test('successful booking stores the ride and notifies the handler', () async {
    await readyToBook();
    final ride = makeRide(RideStatus.requested);
    stubCreate(createAnswer(ride));

    await container.read(bookingProvider.notifier).book();

    final s = container.read(bookingProvider);
    expect(s.submission, SubmissionStatus.success);
    expect(s.createdRide, ride);
    expect(created, [ride]);
  });

  test('double tap → only ONE request (state guard)', () async {
    await readyToBook();
    final gate = Completer<Ride>();
    stubCreate((_) => gate.future);
    final n = container.read(bookingProvider.notifier);

    final first = n.book();
    final second = n.book(); // while the first is in flight
    final third = n.book();
    expect(container.read(bookingProvider).isSubmitting, isTrue);

    gate.complete(makeRide(RideStatus.requested));
    await Future.wait([first, second, third]);

    verify(() => repo.createRide(
          pickup: any(named: 'pickup'),
          destination: any(named: 'destination'),
          category: any(named: 'category'),
          idempotencyKey: any(named: 'idempotencyKey'),
        )).called(1);
  });

  test('cannot book again after success', () async {
    await readyToBook();
    stubCreate(createAnswer(makeRide(RideStatus.requested)));
    final n = container.read(bookingProvider.notifier);
    await n.book();
    await n.book();
    verify(() => repo.createRide(
          pickup: any(named: 'pickup'),
          destination: any(named: 'destination'),
          category: any(named: 'category'),
          idempotencyKey: any(named: 'idempotencyKey'),
        )).called(1);
  });

  test('network failure keeps the SAME idempotency key for the retry', () async {
    await readyToBook();
    final keys = <String>[];
    var call = 0;
    stubCreate((inv) async {
      keys.add(inv.namedArguments[#idempotencyKey] as String);
      if (++call == 1) throw const NetworkFailure();
      return makeRide(RideStatus.requested);
    });
    final n = container.read(bookingProvider.notifier);

    await n.book();
    expect(container.read(bookingProvider).submission, SubmissionStatus.failed);
    expect(container.read(bookingProvider).submitFailure, isA<NetworkFailure>());

    await n.book(); // user taps "Retry booking"
    expect(container.read(bookingProvider).submission, SubmissionStatus.success);
    expect(keys, ['key-1', 'key-1']);
    expect(keyCounter, 1, reason: 'only one key was ever generated');
  });

  test('changing category after a failure uses a new key', () async {
    await readyToBook();
    final keys = <String>[];
    stubCreate((inv) async {
      keys.add(inv.namedArguments[#idempotencyKey] as String);
      throw const TimeoutFailure();
    });
    final n = container.read(bookingProvider.notifier);
    await n.book();
    n.selectCategory(RideCategory.xl);
    await n.book();
    expect(keys, ['key-1', 'key-2']);
  });

  test('a stale estimate response does not overwrite a newer route', () async {
    final slow = Completer<List<dynamic>>();
    var calls = 0;
    when(() => repo.estimate(
            pickup: any(named: 'pickup'),
            destination: any(named: 'destination')))
        .thenAnswer((_) async {
      if (++calls == 1) {
        await slow.future;
        return [kEstimates.first];
      }
      return kEstimates;
    });
    final n = container.read(bookingProvider.notifier);
    n.setDestination(kDestination);
    final first = n.loadEstimates();
    n.setDestination(const Place(
        id: 'p2', name: 'Other', address: '', location: LatLng(25.2, 55.3)));
    await n.loadEstimates();
    slow.complete([]);
    await first;
    expect(container.read(bookingProvider).estimates!.value, kEstimates);
  });
}
