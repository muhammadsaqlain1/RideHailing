import '../../../core/utils/geo.dart';
import '../../ride/domain/driver.dart';
import '../../ride/domain/ride.dart';
import 'fare_estimate.dart';
import 'place.dart';
import 'ride_category.dart';

/// Repositories throw `Failure`s; they never return raw HTTP errors.
abstract interface class BookingRepository {
  Future<List<FareEstimate>> estimate({
    required Place pickup,
    required Place destination,
  });

  /// [idempotencyKey] makes the call safe to retry: the server returns the
  /// same ride instead of creating a duplicate.
  Future<Ride> createRide({
    required Place pickup,
    required Place destination,
    required RideCategory category,
    required String idempotencyKey,
  });

  Future<List<Driver>> nearbyDrivers(LatLng around, {RideCategory? category});
}
