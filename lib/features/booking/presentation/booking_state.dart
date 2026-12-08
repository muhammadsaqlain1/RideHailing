import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors/failures.dart';
import '../../ride/domain/ride.dart';
import '../domain/fare_estimate.dart';
import '../domain/place.dart';
import '../domain/ride_category.dart';

part 'booking_state.freezed.dart';

enum SubmissionStatus { idle, submitting, success, failed }

@freezed
abstract class BookingState with _$BookingState {
  const BookingState._();

  const factory BookingState({
    required Place pickup,
    Place? destination,
    RideCategory? category,

    /// null = not requested yet; otherwise loading / data / error.
    AsyncValue<List<FareEstimate>>? estimates,
    @Default(SubmissionStatus.idle) SubmissionStatus submission,
    Failure? submitFailure,

    /// Generated once per booking attempt and re-used by every retry of it.
    String? idempotencyKey,
    Ride? createdRide,
  }) = _BookingState;

  bool get isSubmitting => submission == SubmissionStatus.submitting;

  FareEstimate? get selectedEstimate {
    final list = estimates?.value;
    if (list == null || category == null) return null;
    for (final e in list) {
      if (e.category == category) return e;
    }
    return null;
  }

  bool get canBook =>
      destination != null && selectedEstimate != null && !isSubmitting &&
      submission != SubmissionStatus.success;
}
