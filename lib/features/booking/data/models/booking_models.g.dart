// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LatLngDto _$LatLngDtoFromJson(Map<String, dynamic> json) => _LatLngDto(
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
);

Map<String, dynamic> _$LatLngDtoToJson(_LatLngDto instance) =>
    <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};

_PlaceDto _$PlaceDtoFromJson(Map<String, dynamic> json) => _PlaceDto(
  id: json['id'] as String,
  name: json['name'] as String,
  address: json['address'] as String,
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
);

Map<String, dynamic> _$PlaceDtoToJson(_PlaceDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'address': instance.address,
  'lat': instance.lat,
  'lng': instance.lng,
};

_EstimateRequestDto _$EstimateRequestDtoFromJson(Map<String, dynamic> json) =>
    _EstimateRequestDto(
      pickup: PlaceDto.fromJson(json['pickup'] as Map<String, dynamic>),
      destination: PlaceDto.fromJson(
        json['destination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$EstimateRequestDtoToJson(_EstimateRequestDto instance) =>
    <String, dynamic>{
      'pickup': instance.pickup.toJson(),
      'destination': instance.destination.toJson(),
    };

_FareEstimateDto _$FareEstimateDtoFromJson(Map<String, dynamic> json) =>
    _FareEstimateDto(
      category: json['category'] as String,
      fare: (json['fare'] as num).toDouble(),
      currency: json['currency'] as String,
      etaMinutes: (json['eta_minutes'] as num).toInt(),
      tripMinutes: (json['trip_minutes'] as num).toInt(),
      distanceKm: (json['distance_km'] as num).toDouble(),
    );

Map<String, dynamic> _$FareEstimateDtoToJson(_FareEstimateDto instance) =>
    <String, dynamic>{
      'category': instance.category,
      'fare': instance.fare,
      'currency': instance.currency,
      'eta_minutes': instance.etaMinutes,
      'trip_minutes': instance.tripMinutes,
      'distance_km': instance.distanceKm,
    };

_EstimateResponseDto _$EstimateResponseDtoFromJson(Map<String, dynamic> json) =>
    _EstimateResponseDto(
      estimates: (json['estimates'] as List<dynamic>)
          .map((e) => FareEstimateDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$EstimateResponseDtoToJson(
  _EstimateResponseDto instance,
) => <String, dynamic>{
  'estimates': instance.estimates.map((e) => e.toJson()).toList(),
};

_CreateRideRequestDto _$CreateRideRequestDtoFromJson(
  Map<String, dynamic> json,
) => _CreateRideRequestDto(
  pickup: PlaceDto.fromJson(json['pickup'] as Map<String, dynamic>),
  destination: PlaceDto.fromJson(json['destination'] as Map<String, dynamic>),
  category: json['category'] as String,
);

Map<String, dynamic> _$CreateRideRequestDtoToJson(
  _CreateRideRequestDto instance,
) => <String, dynamic>{
  'pickup': instance.pickup.toJson(),
  'destination': instance.destination.toJson(),
  'category': instance.category,
};
