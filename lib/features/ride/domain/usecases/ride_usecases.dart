import '../../../../core/errors/failures.dart';
import '../ride.dart';
import '../ride_repository.dart';
import '../ride_state_machine.dart';

class GetRideUseCase {
  const GetRideUseCase(this._repo);
  final RideRepository _repo;
  Future<Ride> call(String id) => _repo.getRide(id);
}

class CancelRideUseCase {
  const CancelRideUseCase(this._repo);
  final RideRepository _repo;

  /// Blocks cancellation locally when the state machine forbids it (e.g. the
  /// ride is already completed) without hitting the network.
  Future<Ride> call(Ride ride) {
    if (!RideStateMachine.canCancel(ride.status)) {
      throw InvalidStateFailure(
          'This ride is already ${ride.status.wire.replaceAll('_', ' ')} '
          'and cannot be cancelled.');
    }
    return _repo.cancelRide(ride.id);
  }
}
