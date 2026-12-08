import '../../../core/network/error_mapper.dart';
import '../domain/ride.dart';
import '../domain/ride_repository.dart';
import 'models/ride_models.dart';
import 'ride_remote_data_source.dart';

class RideRepositoryImpl implements RideRepository {
  const RideRepositoryImpl(this._remote);
  final RideRemoteDataSource _remote;

  @override
  Future<Ride> getRide(String id) =>
      guardApi(() async => (await _remote.getRide(id)).toEntity());

  @override
  Future<Ride> cancelRide(String id) =>
      guardApi(() async => (await _remote.cancelRide(id)).toEntity());
}
