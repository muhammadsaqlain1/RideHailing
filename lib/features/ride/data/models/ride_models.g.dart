// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DriverDto _$DriverDtoFromJson(Map<String, dynamic> json) => _DriverDto(
  id: json['id'] as String,
  name: json['name'] as String,
  rating: (json['rating'] as num).toDouble(),
  vehicleModel: json['vehicle_model'] as String,
  plate: json['plate'] as String,
  location: json['location'] == null
      ? null
      : LatLngDto.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DriverDtoToJson(_DriverDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'rating': instance.rating,
      'vehicle_model': instance.vehicleModel,
      'plate': instance.plate,
      'location': instance.location?.toJson(),
    };

_RideDto _$RideDtoFromJson(Map<String, dynamic> json) => _RideDto(
  id: json['id'] as String,
  status: json['status'] as String,
  pickup: PlaceDto.fromJson(json['pickup'] as Map<String, dynamic>),
  destination: PlaceDto.fromJson(json['destination'] as Map<String, dynamic>),
  category: json['category'] as String,
  estimatedFare: (json['estimated_fare'] as num).toDouble(),
  currency: json['currency'] as String,
  driver: json['driver'] == null
      ? null
      : DriverDto.fromJson(json['driver'] as Map<String, dynamic>),
  driverLocation: json['driver_location'] == null
      ? null
      : LatLngDto.fromJson(json['driver_location'] as Map<String, dynamic>),
  etaSeconds: (json['eta_seconds'] as num?)?.toInt(),
  seq: (json['seq'] as num?)?.toInt() ?? 0,
  finalFare: (json['final_fare'] as num?)?.toDouble(),
  distanceKm: (json['distance_km'] as num?)?.toDouble(),
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  cancelReason: json['cancel_reason'] as String?,
);

Map<String, dynamic> _$RideDtoToJson(_RideDto instance) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'pickup': instance.pickup.toJson(),
  'destination': instance.destination.toJson(),
  'category': instance.category,
  'estimated_fare': instance.estimatedFare,
  'currency': instance.currency,
  'driver': instance.driver?.toJson(),
  'driver_location': instance.driverLocation?.toJson(),
  'eta_seconds': instance.etaSeconds,
  'seq': instance.seq,
  'final_fare': instance.finalFare,
  'distance_km': instance.distanceKm,
  'duration_minutes': instance.durationMinutes,
  'cancel_reason': instance.cancelReason,
};

_NearbyDriversResponseDto _$NearbyDriversResponseDtoFromJson(
  Map<String, dynamic> json,
) => _NearbyDriversResponseDto(
  drivers: (json['drivers'] as List<dynamic>)
      .map((e) => DriverDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NearbyDriversResponseDtoToJson(
  _NearbyDriversResponseDto instance,
) => <String, dynamic>{
  'drivers': instance.drivers.map((e) => e.toJson()).toList(),
};
