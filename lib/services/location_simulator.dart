import '../core/utils/geo.dart';

/// Simulates device GPS and driver movement. A real app would wrap the
/// platform location plugin behind the same shape.
class LocationSimulator {
  const LocationSimulator();

  /// Fixed "current location" so demos are deterministic.
  static const LatLng currentLocation = LatLng(25.1851, 55.2620);

  /// [steps] evenly spaced points from [from] to [to] (excludes [from],
  /// includes [to]).
  List<LatLng> path(LatLng from, LatLng to, int steps) => [
        for (var i = 1; i <= steps; i++) Geo.lerp(from, to, i / steps),
      ];
}
