/// Ride lifecycle states.
///
/// requested → searching → driverAssigned → driverArriving → inProgress →
/// completed, plus the terminal cancelled / driverCancelled / failed.
enum RideStatus {
  requested('requested'),
  searching('searching'),
  driverAssigned('driver_assigned'),
  driverArriving('driver_arriving'),
  inProgress('in_progress'),
  completed('completed'),
  cancelled('cancelled'),
  driverCancelled('driver_cancelled'),
  failed('failed');

  const RideStatus(this.wire);
  final String wire;

  bool get isTerminal => const {
        completed,
        cancelled,
        driverCancelled,
        failed,
      }.contains(this);

  bool get isActive => !isTerminal;

  /// Driver location updates are meaningful in these states.
  bool get tracksDriver =>
      this == driverAssigned || this == driverArriving || this == inProgress;

  static RideStatus fromWire(String value) {
    for (final s in values) {
      if (s.wire == value) return s;
    }
    throw FormatException('Unknown ride status: $value');
  }
}
