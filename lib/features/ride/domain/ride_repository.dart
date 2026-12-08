import 'ride.dart';

abstract interface class RideRepository {
  Future<Ride> getRide(String id);

  /// Throws `ConflictFailure` if the ride can no longer be cancelled.
  Future<Ride> cancelRide(String id);
}
