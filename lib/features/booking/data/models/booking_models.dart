import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/geo.dart';
import '../../domain/fare_estimate.dart';
import '../../domain/place.dart';
import '../../domain/ride_category.dart';

part 'booking_models.freezed.dart';
part 'booking_models.g.dart';

@freezed
abstract class LatLngDto with _$LatLngDto {
  const factory LatLngDto({required double lat, required double lng}) =
      _LatLngDto;
  factory LatLngDto.fromJson(Map<String, dynamic> json) =>
      _$LatLngDtoFromJson(json);
  factory LatLngDto.fromEntity(LatLng l) => LatLngDto(lat: l.lat, lng: l.lng);
}

extension LatLngDtoX on LatLngDto {
  LatLng toEntity() => LatLng(lat, lng);
}

@freezed
abstract class PlaceDto with _$PlaceDto {
  const factory PlaceDto({
    required String id,
    required String name,
    required String address,
    required double lat,
    required double lng,
  }) = _PlaceDto;
  factory PlaceDto.fromJson(Map<String, dynamic> json) =>
      _$PlaceDtoFromJson(json);
  factory PlaceDto.fromEntity(Place p) => PlaceDto(
        id: p.id,
        name: p.name,
        address: p.address,
        lat: p.location.lat,
        lng: p.location.lng,
      );
}

extension PlaceDtoX on PlaceDto {
  Place toEntity() =>
      Place(id: id, name: name, address: address, location: LatLng(lat, lng));
}

/// POST /api/rides/estimate request body.
@freezed
abstract class EstimateRequestDto with _$EstimateRequestDto {
  const factory EstimateRequestDto({
    required PlaceDto pickup,
    required PlaceDto destination,
  }) = _EstimateRequestDto;
  factory EstimateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$EstimateRequestDtoFromJson(json);
}

@freezed
abstract class FareEstimateDto with _$FareEstimateDto {
  const factory FareEstimateDto({
    required String category,
    required double fare,
    required String currency,
    required int etaMinutes,
    required int tripMinutes,
    required double distanceKm,
  }) = _FareEstimateDto;
  factory FareEstimateDto.fromJson(Map<String, dynamic> json) =>
      _$FareEstimateDtoFromJson(json);
}

extension FareEstimateDtoX on FareEstimateDto {
  FareEstimate toEntity() => FareEstimate(
        category: RideCategory.fromWire(category),
        fare: fare,
        currency: currency,
        pickupEtaMinutes: etaMinutes,
        tripMinutes: tripMinutes,
        distanceKm: distanceKm,
      );
}

/// POST /api/rides/estimate response body.
@freezed
abstract class EstimateResponseDto with _$EstimateResponseDto {
  const factory EstimateResponseDto({
    required List<FareEstimateDto> estimates,
  }) = _EstimateResponseDto;
  factory EstimateResponseDto.fromJson(Map<String, dynamic> json) =>
      _$EstimateResponseDtoFromJson(json);
}

/// POST /api/rides request body.
@freezed
abstract class CreateRideRequestDto with _$CreateRideRequestDto {
  const factory CreateRideRequestDto({
    required PlaceDto pickup,
    required PlaceDto destination,
    required String category,
  }) = _CreateRideRequestDto;
  factory CreateRideRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateRideRequestDtoFromJson(json);
}
