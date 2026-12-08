import 'dart:convert';

import '../../../core/utils/geo.dart';
import '../domain/ride_event.dart';
import '../domain/ride_status.dart';
import 'models/ride_models.dart';

/// Parses a raw WebSocket frame into a [RideEvent].
///
/// Throws [FormatException] for malformed frames or unknown event types; the
/// socket service logs and drops those instead of crashing.
///
/// Schema: `{"type": "...", "ride_id": "...", "seq": 7, "ts": ISO-8601,
/// "data": {...}}` (see README).
RideEvent parseRideEvent(Object? raw) {
  final decoded = raw is String ? jsonDecode(raw) : raw;
  if (decoded is! Map) throw const FormatException('event is not an object');
  try {
    final type = decoded['type'] as String;
    final rideId = decoded['ride_id'] as String;
    final seq = (decoded['seq'] as num).toInt();
    final ts = DateTime.parse(decoded['ts'] as String);
    final data = (decoded['data'] as Map?)?.cast<String, dynamic>() ?? {};

    LatLng loc() =>
        LatLng((data['lat'] as num).toDouble(), (data['lng'] as num).toDouble());

    switch (type) {
      case 'driver_assigned':
        return DriverAssigned(
          rideId: rideId,
          seq: seq,
          timestamp: ts,
          driver: DriverDto.fromJson(
                  (data['driver'] as Map).cast<String, dynamic>())
              .toEntity(),
          location: loc(),
          etaSeconds: (data['eta_seconds'] as num).toInt(),
        );
      case 'driver_location_update':
        return DriverLocationUpdate(
          rideId: rideId,
          seq: seq,
          timestamp: ts,
          location: loc(),
          etaSeconds: (data['eta_seconds'] as num).toInt(),
        );
      case 'ride_status_update':
        return RideStatusUpdate(
          rideId: rideId,
          seq: seq,
          timestamp: ts,
          status: RideStatus.fromWire(data['status'] as String),
        );
      case 'ride_completed':
        return RideCompleted(
          rideId: rideId,
          seq: seq,
          timestamp: ts,
          finalFare: (data['final_fare'] as num).toDouble(),
          distanceKm: (data['distance_km'] as num).toDouble(),
          durationMinutes: (data['duration_minutes'] as num).toInt(),
        );
      case 'driver_cancelled':
        return DriverCancelled(
          rideId: rideId,
          seq: seq,
          timestamp: ts,
          reason: (data['reason'] as String?) ?? 'The driver cancelled.',
        );
      default:
        throw FormatException('unknown event type: $type');
    }
  } on TypeError catch (e) {
    throw FormatException('malformed event: $e');
  }
}
