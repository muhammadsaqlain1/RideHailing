import '../../../../core/utils/geo.dart';
import '../../../ride/domain/driver.dart';
import '../../../ride/domain/ride.dart';
import '../booking_repository.dart';
import '../fare_estimate.dart';
import '../place.dart';
import '../ride_category.dart';

class EstimateFareUseCase {
  const EstimateFareUseCase(this._repo);
  final BookingRepository _repo;
  Future<List<FareEstimate>> call(Place pickup, Place destination) =>
      _repo.estimate(pickup: pickup, destination: destination);
}

class CreateRideUseCase {
  const CreateRideUseCase(this._repo);
  final BookingRepository _repo;
  Future<Ride> call({
    required Place pickup,
    required Place destination,
    required RideCategory category,
    required String idempotencyKey,
  }) =>
      _repo.createRide(
        pickup: pickup,
        destination: destination,
        category: category,
        idempotencyKey: idempotencyKey,
      );
}

class GetNearbyDriversUseCase {
  const GetNearbyDriversUseCase(this._repo);
  final BookingRepository _repo;
  Future<List<Driver>> call(LatLng around, {RideCategory? category}) =>
      _repo.nearbyDrivers(around, category: category);
}
