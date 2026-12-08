import 'ride_status.dart';

/// Explicit state machine. The single source of truth for which ride status
/// transitions are legal; both the event reducer and cancel guard use it.
abstract final class RideStateMachine {
  static const Map<RideStatus, Set<RideStatus>> _allowed = {
    RideStatus.requested: {
      RideStatus.searching,
      RideStatus.cancelled,
      RideStatus.failed,
    },
    RideStatus.searching: {
      RideStatus.driverAssigned,
      RideStatus.cancelled,
      RideStatus.failed,
    },
    RideStatus.driverAssigned: {
      RideStatus.driverArriving,
      RideStatus.cancelled,
      RideStatus.driverCancelled,
      RideStatus.failed,
    },
    RideStatus.driverArriving: {
      RideStatus.inProgress,
      RideStatus.cancelled,
      RideStatus.driverCancelled,
      RideStatus.failed,
    },
    RideStatus.inProgress: {
      RideStatus.completed,
      RideStatus.cancelled,
      RideStatus.failed,
    },
    // Terminal states: nothing may follow.
    RideStatus.completed: {},
    RideStatus.cancelled: {},
    RideStatus.driverCancelled: {},
    RideStatus.failed: {},
  };

  static bool canTransition(RideStatus from, RideStatus to) =>
      _allowed[from]!.contains(to);

  /// A ride may be cancelled by the rider only while it is active.
  static bool canCancel(RideStatus status) =>
      canTransition(status, RideStatus.cancelled);
}
