import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../booking/data/models/booking_models.dart';
import '../../../booking/domain/ride_category.dart';
import '../../domain/driver.dart';
import '../../domain/ride.dart';
import '../../domain/ride_status.dart';

part 'ride_models.freezed.dart';
part 'ride_models.g.dart';

@freezed
abstract class DriverDto with _$DriverDto {
  const factory DriverDto({
    required String id,
    required String name,
    required double rating,
    required String vehicleModel,
    required String plate,
    LatLngDto? location,
  }) = _DriverDto;
  factory DriverDto.fromJson(Map<String, dynamic> json) =>
      _$DriverDtoFromJson(json);
}

extension DriverDtoX on DriverDto {
  Driver toEntity() => Driver(
        id: id,
        name: name,
        rating: rating,
        vehicleModel: vehicleModel,
        plate: plate,
      );
}

/// GET /api/rides/{id}, POST /api/rides, POST /api/rides/{id}/cancel body.
@freezed
abstract class RideDto with _$RideDto {
  const factory RideDto({
    required String id,
    required String status,
    required PlaceDto pickup,
    required PlaceDto destination,
    required String category,
    required double estimatedFare,
    required String currency,
    DriverDto? driver,
    LatLngDto? driverLocation,
    int? etaSeconds,
    @Default(0) int seq,
    double? finalFare,
    double? distanceKm,
    int? durationMinutes,
    String? cancelReason,
  }) = _RideDto;
  factory RideDto.fromJson(Map<String, dynamic> json) =>
      _$RideDtoFromJson(json);
}

extension RideDtoX on RideDto {
  /// Throws [FormatException] on unknown enum values.
  Ride toEntity() => Ride(
        id: id,
        status: RideStatus.fromWire(status),
        pickup: pickup.toEntity(),
        destination: destination.toEntity(),
        category: RideCategory.fromWire(category),
        estimatedFare: estimatedFare,
        currency: currency,
        driver: driver?.toEntity(),
        driverLocation: driverLocation?.toEntity(),
        etaSeconds: etaSeconds,
        seq: seq,
        finalFare: finalFare,
        distanceKm: distanceKm,
        durationMinutes: durationMinutes,
        cancelReason: cancelReason,
      );
}

/// GET /api/drivers/nearby response body.
@freezed
abstract class NearbyDriversResponseDto with _$NearbyDriversResponseDto {
  const factory NearbyDriversResponseDto({
    required List<DriverDto> drivers,
  }) = _NearbyDriversResponseDto;
  factory NearbyDriversResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NearbyDriversResponseDtoFromJson(json);
}
