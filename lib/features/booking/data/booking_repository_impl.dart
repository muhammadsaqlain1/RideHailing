import '../../../core/network/error_mapper.dart';
import '../../../core/utils/geo.dart';
import '../../ride/data/models/ride_models.dart';
import '../../ride/domain/driver.dart';
import '../../ride/domain/ride.dart';
import '../domain/booking_repository.dart';
import '../domain/fare_estimate.dart';
import '../domain/place.dart';
import '../domain/ride_category.dart';
import 'booking_remote_data_source.dart';
import 'models/booking_models.dart';

class BookingRepositoryImpl implements BookingRepository {
  const BookingRepositoryImpl(this._remote);
  final BookingRemoteDataSource _remote;

  @override
  Future<List<FareEstimate>> estimate({
    required Place pickup,
    required Place destination,
  }) =>
      guardApi(() async {
        final dto = await _remote.estimate(EstimateRequestDto(
          pickup: PlaceDto.fromEntity(pickup),
          destination: PlaceDto.fromEntity(destination),
        ));
        return dto.estimates.map((e) => e.toEntity()).toList();
      });

  @override
  Future<Ride> createRide({
    required Place pickup,
    required Place destination,
    required RideCategory category,
    required String idempotencyKey,
  }) =>
      guardApi(() async {
        final dto = await _remote.createRide(
          CreateRideRequestDto(
            pickup: PlaceDto.fromEntity(pickup),
            destination: PlaceDto.fromEntity(destination),
            category: category.wire,
          ),
          idempotencyKey,
        );
        return dto.toEntity();
      });

  @override
  Future<List<Driver>> nearbyDrivers(LatLng around,
          {RideCategory? category}) =>
      guardApi(() async {
        final dto = await _remote.nearbyDrivers(
            lat: around.lat, lng: around.lng, category: category?.wire);
        return dto.drivers.map((d) => d.toEntity()).toList();
      });
}
