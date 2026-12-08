import 'dart:math' as math;

import 'fare_estimate.dart';
import 'ride_category.dart';

/// Fare estimation rules: `(base + perKm·km + perMin·min) × surge`, never
/// below the category minimum, rounded to 2 decimals.
class FareCalculator {
  const FareCalculator({this.averageSpeedKmh = 30, this.currency = 'AED'});

  final double averageSpeedKmh;
  final String currency;

  FareEstimate estimate({
    required RideCategory category,
    required double distanceKm,
    required int pickupEtaMinutes,
    double surge = 1.0,
  }) {
    if (distanceKm < 0 || distanceKm.isNaN) {
      throw ArgumentError.value(distanceKm, 'distanceKm', 'must be >= 0');
    }
    if (surge < 1.0) {
      throw ArgumentError.value(surge, 'surge', 'must be >= 1.0');
    }
    final tripMinutes = math.max(1, (distanceKm / averageSpeedKmh * 60).ceil());
    final raw = (category.baseFare +
            category.perKm * distanceKm +
            category.perMinute * tripMinutes) *
        surge;
    final fare = (math.max(raw, category.minFare) * 100).round() / 100;
    return FareEstimate(
      category: category,
      fare: fare,
      currency: currency,
      pickupEtaMinutes: pickupEtaMinutes,
      tripMinutes: tripMinutes,
      distanceKm: (distanceKm * 10).round() / 10,
    );
  }
}
