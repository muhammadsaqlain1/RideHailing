import 'dart:math' as math;

import 'package:equatable/equatable.dart';

/// Minimal lat/lng value type so the domain layer stays free of map SDKs.
class LatLng extends Equatable {
  const LatLng(this.lat, this.lng);
  final double lat;
  final double lng;

  @override
  List<Object?> get props => [lat, lng];

  @override
  String toString() => 'LatLng($lat, $lng)';
}

abstract final class Geo {
  /// Great-circle distance in kilometres (haversine).
  static double distanceKm(LatLng a, LatLng b) {
    const r = 6371.0;
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(b.lat - a.lat);
    final dLng = rad(b.lng - a.lng);
    final h = math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(a.lat)) *
            math.cos(rad(b.lat)) *
            math.pow(math.sin(dLng / 2), 2);
    return 2 * r * math.asin(math.sqrt(h.toDouble()));
  }

  static LatLng lerp(LatLng a, LatLng b, double t) =>
      LatLng(a.lat + (b.lat - a.lat) * t, a.lng + (b.lng - a.lng) * t);

  /// Heading in degrees (0 = north, clockwise) from [a] to [b].
  static double heading(LatLng a, LatLng b) {
    final dy = b.lat - a.lat;
    final dx = (b.lng - a.lng) * math.cos(a.lat * math.pi / 180);
    final deg = math.atan2(dx, dy) * 180 / math.pi;
    return (deg + 360) % 360;
  }
}
