import '../../../core/utils/logger.dart';
import 'ride.dart';
import 'ride_event.dart';
import 'ride_state_machine.dart';
import 'ride_status.dart';

sealed class ReduceResult {
  const ReduceResult();
}

/// Event was valid and produced a new ride.
class Applied extends ReduceResult {
  const Applied(this.ride);
  final Ride ride;
}

/// Event was dropped (duplicate, out of order, invalid transition...).
class Ignored extends ReduceResult {
  const Ignored(this.reason);
  final String reason;
}

/// A sequence gap was detected: events were missed, so local state can no
/// longer be trusted. The caller should re-sync with `GET /api/rides/{id}`.
class NeedsResync extends ReduceResult {
  const NeedsResync(this.reason);
  final String reason;
}

/// Applies a server event to a [Ride], enforcing the state machine and the
/// event sequence rules. Pure function: the same inputs give the same result.
abstract final class RideReducer {
  static ReduceResult apply(Ride ride, RideEvent event) {
    if (event.rideId != ride.id) {
      return _ignore('event for another ride (${event.rideId})');
    }
    if (event.seq <= ride.seq) {
      return _ignore('stale/duplicate seq ${event.seq} <= ${ride.seq}');
    }
    if (ride.status.isTerminal) {
      return _ignore('ride already ${ride.status.wire}');
    }
    if (event.seq > ride.seq + 1) {
      appLog('seq gap: have ${ride.seq}, got ${event.seq}', name: 'ride');
      return NeedsResync('missed events between ${ride.seq} and ${event.seq}');
    }

    switch (event) {
      case DriverAssigned():
        if (!_can(ride, RideStatus.driverAssigned)) return _invalid(ride, event);
        return Applied(ride.copyWith(
          status: RideStatus.driverAssigned,
          driver: event.driver,
          driverLocation: event.location,
          etaSeconds: event.etaSeconds,
          seq: event.seq,
        ));
      case DriverLocationUpdate():
        if (!ride.status.tracksDriver) {
          return _ignore('location update while ${ride.status.wire}');
        }
        return Applied(ride.copyWith(
          driverLocation: event.location,
          etaSeconds: event.etaSeconds,
          seq: event.seq,
        ));
      case RideStatusUpdate():
        if (!_can(ride, event.status)) return _invalid(ride, event);
        return Applied(ride.copyWith(status: event.status, seq: event.seq));
      case RideCompleted():
        if (!_can(ride, RideStatus.completed)) return _invalid(ride, event);
        return Applied(ride.copyWith(
          status: RideStatus.completed,
          finalFare: event.finalFare,
          distanceKm: event.distanceKm,
          durationMinutes: event.durationMinutes,
          seq: event.seq,
        ));
      case DriverCancelled():
        if (!_can(ride, RideStatus.driverCancelled)) {
          return _invalid(ride, event);
        }
        return Applied(ride.copyWith(
          status: RideStatus.driverCancelled,
          cancelReason: event.reason,
          seq: event.seq,
        ));
    }
  }

  static bool _can(Ride ride, RideStatus to) =>
      RideStateMachine.canTransition(ride.status, to);

  static ReduceResult _invalid(Ride ride, RideEvent event) =>
      _ignore('invalid transition from ${ride.status.wire} by '
          '${event.runtimeType}');

  static ReduceResult _ignore(String reason) {
    appLog('ignored event: $reason', name: 'ride');
    return Ignored(reason);
  }
}
