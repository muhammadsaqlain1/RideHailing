import 'package:equatable/equatable.dart';

import '../../../core/utils/geo.dart';
import '../../booking/domain/place.dart';
import '../../booking/domain/ride_category.dart';
import 'driver.dart';
import 'ride_status.dart';

class Ride extends Equatable {
  const Ride({
    required this.id,
    required this.status,
    required this.pickup,
    required this.destination,
    required this.category,
    required this.estimatedFare,
    required this.currency,
    this.driver,
    this.driverLocation,
    this.etaSeconds,
    this.seq = 0,
    this.finalFare,
    this.distanceKm,
    this.durationMinutes,
    this.cancelReason,
  });

  final String id;
  final RideStatus status;
  final Place pickup;
  final Place destination;
  final RideCategory category;
  final double estimatedFare;
  final String currency;
  final Driver? driver;
  final LatLng? driverLocation;

  /// Seconds until driver reaches pickup (or destination when in progress).
  final int? etaSeconds;

  /// Sequence number of the last server event applied. Used to drop stale or
  /// duplicate events.
  final int seq;
  final double? finalFare;
  final double? distanceKm;
  final int? durationMinutes;
  final String? cancelReason;

  Ride copyWith({
    RideStatus? status,
    Driver? driver,
    LatLng? driverLocation,
    int? etaSeconds,
    int? seq,
    double? finalFare,
    double? distanceKm,
    int? durationMinutes,
    String? cancelReason,
  }) =>
      Ride(
        id: id,
        status: status ?? this.status,
        pickup: pickup,
        destination: destination,
        category: category,
        estimatedFare: estimatedFare,
        currency: currency,
        driver: driver ?? this.driver,
        driverLocation: driverLocation ?? this.driverLocation,
        etaSeconds: etaSeconds ?? this.etaSeconds,
        seq: seq ?? this.seq,
        finalFare: finalFare ?? this.finalFare,
        distanceKm: distanceKm ?? this.distanceKm,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        cancelReason: cancelReason ?? this.cancelReason,
      );

  @override
  List<Object?> get props => [
        id,
        status,
        pickup,
        destination,
        category,
        estimatedFare,
        currency,
        driver,
        driverLocation,
        etaSeconds,
        seq,
        finalFare,
        distanceKm,
        durationMinutes,
        cancelReason,
      ];
}
