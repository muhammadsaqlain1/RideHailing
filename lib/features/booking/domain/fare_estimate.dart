import 'package:equatable/equatable.dart';

import 'ride_category.dart';

class FareEstimate extends Equatable {
  const FareEstimate({
    required this.category,
    required this.fare,
    required this.currency,
    required this.pickupEtaMinutes,
    required this.tripMinutes,
    required this.distanceKm,
  });
  final RideCategory category;
  final double fare;
  final String currency;

  /// Minutes until a driver of this category reaches the pickup point.
  final int pickupEtaMinutes;
  final int tripMinutes;
  final double distanceKm;

  @override
  List<Object?> get props =>
      [category, fare, currency, pickupEtaMinutes, tripMinutes, distanceKm];
}
