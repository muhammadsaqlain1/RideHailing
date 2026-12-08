import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/errors/failures.dart';
import '../../../core/utils/logger.dart';
import '../../../services/connectivity_service.dart';
import '../../../mock/mock_data.dart';
import '../../ride/domain/ride.dart';
import '../domain/nearby_driver.dart';
import '../domain/place.dart';
import '../domain/ride_category.dart';
import '../../ride/presentation/ride_providers.dart';
import 'booking_di.dart';
import 'booking_state.dart';

/// Generates idempotency keys. Overridable so tests can assert on them.
final idempotencyKeyGeneratorProvider =
    Provider<String Function()>((_) => () => const Uuid().v4());

/// Called after a ride is successfully created (wired to the active-ride
/// notifier in the ride feature).
final rideCreatedHandlerProvider = Provider<void Function(Ride ride)>(
    (ref) => (ride) => ref.read(activeRideProvider.notifier).start(ride));

/// Owns the booking draft (pickup, destination, category) and the guarded
/// submission of the ride request.
class BookingNotifier extends Notifier<BookingState> {
  int _estimateRequestId = 0;

  @override
  BookingState build() {
    // Edge case: connection lost mid-booking. When it returns, retry once with
    // the SAME idempotency key, so the server can never create a second ride.
    ref.listen(isOnlineProvider, (prev, next) {
      if (prev?.value == false && next.value == true) _retryAfterReconnect();
    });
    return const BookingState(pickup: MockData.currentLocationPlace);
  }

  void _retryAfterReconnect() {
    final f = state.submitFailure;
    if (state.submission == SubmissionStatus.failed &&
        (f is NetworkFailure || f is TimeoutFailure)) {
      appLog('back online: retrying booking with same key', name: 'booking');
      book();
    }
  }

  // ------------------------------------------------------------- draft

  void setPickup(Place place) {
    state = _resetRequest(state.copyWith(pickup: place));
  }

  void setDestination(Place place) {
    state = _resetRequest(state.copyWith(destination: place));
  }

  void selectCategory(RideCategory category) {
    if (state.isSubmitting) return;
    // A different category is a different request → needs a fresh key.
    state = state.copyWith(
      category: category,
      idempotencyKey: category == state.category ? state.idempotencyKey : null,
      submission: SubmissionStatus.idle,
      submitFailure: null,
    );
  }

  /// Changing the route invalidates estimates and any previous attempt.
  BookingState _resetRequest(BookingState s) {
    _estimateRequestId++; // drop in-flight estimate responses
    return s.copyWith(
      estimates: null,
      category: null,
      idempotencyKey: null,
      submission: SubmissionStatus.idle,
      submitFailure: null,
      createdRide: null,
    );
  }

  // --------------------------------------------------------- estimates

  Future<void> loadEstimates() async {
    final destination = state.destination;
    if (destination == null) return;
    final requestId = ++_estimateRequestId;
    state = state.copyWith(estimates: const AsyncLoading());
    try {
      final list =
          await ref.read(estimateFareUseCaseProvider)(state.pickup, destination);
      if (requestId != _estimateRequestId) return; // superseded
      state = state.copyWith(
        estimates: AsyncData(list),
        category: state.category ?? (list.isEmpty ? null : list.first.category),
      );
    } on Failure catch (f, st) {
      if (requestId != _estimateRequestId) return;
      state = state.copyWith(estimates: AsyncError(f, st));
    }
  }

  // ----------------------------------------------------------- booking

  /// Submits the ride request. Safe against duplicates three ways:
  ///  1. the notifier ignores calls while one is in flight / already done,
  ///  2. the UI button is disabled while [BookingState.isSubmitting],
  ///  3. every request carries an Idempotency-Key that stays the same across
  ///     retries, so the server returns the same ride instead of a new one.
  Future<void> book() async {
    if (state.isSubmitting) {
      appLog('book() ignored: already submitting', name: 'booking');
      return;
    }
    if (state.submission == SubmissionStatus.success) return;
    final destination = state.destination;
    final category = state.category;
    if (destination == null || category == null || !state.canBook) return;

    final key = state.idempotencyKey ?? ref.read(idempotencyKeyGeneratorProvider)();
    state = state.copyWith(
      submission: SubmissionStatus.submitting,
      submitFailure: null,
      idempotencyKey: key,
    );
    try {
      final ride = await ref.read(createRideUseCaseProvider)(
        pickup: state.pickup,
        destination: destination,
        category: category,
        idempotencyKey: key,
      );
      state = state.copyWith(
        submission: SubmissionStatus.success,
        createdRide: ride,
      );
      ref.read(rideCreatedHandlerProvider)(ride);
    } on Failure catch (f) {
      // Key is kept: a retry re-sends the same key (no duplicate ride).
      state = state.copyWith(
        submission: SubmissionStatus.failed,
        submitFailure: f,
      );
    }
  }

  /// "Find another driver" after a driver cancel: same trip, brand-new
  /// request (new idempotency key).
  Future<void> rebookFrom(Ride previous) async {
    state = BookingState(
      pickup: previous.pickup,
      destination: previous.destination,
      category: previous.category,
      estimates: state.estimates,
    );
    // Estimates may be absent after an app restart; booking only needs the
    // category, so bypass the estimate lookup guard.
    final key = ref.read(idempotencyKeyGeneratorProvider)();
    state = state.copyWith(
        submission: SubmissionStatus.submitting, idempotencyKey: key);
    try {
      final ride = await ref.read(createRideUseCaseProvider)(
        pickup: previous.pickup,
        destination: previous.destination,
        category: previous.category,
        idempotencyKey: key,
      );
      state = state.copyWith(
          submission: SubmissionStatus.success, createdRide: ride);
      ref.read(rideCreatedHandlerProvider)(ride);
    } on Failure catch (f) {
      state = state.copyWith(
          submission: SubmissionStatus.failed, submitFailure: f);
    }
  }

  /// Clears the draft (after a ride ends or the user abandons booking).
  void reset() {
    _estimateRequestId++;
    state = const BookingState(pickup: MockData.currentLocationPlace);
  }
}

final bookingProvider =
    NotifierProvider<BookingNotifier, BookingState>(BookingNotifier.new);

/// Drivers shown on the home map.
final nearbyDriversProvider =
    FutureProvider.autoDispose<List<NearbyDriver>>(retry: (_, _) => null, (ref) async {
  final pickup = ref.watch(bookingProvider.select((s) => s.pickup));
  return ref.read(nearbyDriversUseCaseProvider)(pickup.location);
});

/// Searchable place list (mock "geocoder").
final placeSearchProvider = Provider.family<List<Place>, String>((ref, query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return MockData.places;
  return MockData.places
      .where((p) =>
          p.name.toLowerCase().contains(q) || p.address.toLowerCase().contains(q))
      .toList();
});
