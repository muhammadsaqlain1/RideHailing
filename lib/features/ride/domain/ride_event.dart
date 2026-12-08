import '../../../core/utils/geo.dart';
import 'driver.dart';
import 'ride_status.dart';

/// Real-time events pushed over the WebSocket. Every event carries the ride
/// id, a per-ride monotonically increasing [seq] and a timestamp.
sealed class RideEvent {
  const RideEvent({
    required this.rideId,
    required this.seq,
    required this.timestamp,
  });
  final String rideId;
  final int seq;
  final DateTime timestamp;
}

class DriverAssigned extends RideEvent {
  const DriverAssigned({
    required super.rideId,
    required super.seq,
    required super.timestamp,
    required this.driver,
    required this.location,
    required this.etaSeconds,
  });
  final Driver driver;
  final LatLng location;
  final int etaSeconds;
}

class DriverLocationUpdate extends RideEvent {
  const DriverLocationUpdate({
    required super.rideId,
    required super.seq,
    required super.timestamp,
    required this.location,
    required this.etaSeconds,
  });
  final LatLng location;
  final int etaSeconds;
}

class RideStatusUpdate extends RideEvent {
  const RideStatusUpdate({
    required super.rideId,
    required super.seq,
    required super.timestamp,
    required this.status,
  });
  final RideStatus status;
}

class RideCompleted extends RideEvent {
  const RideCompleted({
    required super.rideId,
    required super.seq,
    required super.timestamp,
    required this.finalFare,
    required this.distanceKm,
    required this.durationMinutes,
  });
  final double finalFare;
  final double distanceKm;
  final int durationMinutes;
}

class DriverCancelled extends RideEvent {
  const DriverCancelled({
    required super.rideId,
    required super.seq,
    required super.timestamp,
    required this.reason,
  });
  final String reason;
}
