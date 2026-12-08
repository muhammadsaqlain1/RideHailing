import 'package:dio/dio.dart';

import '../../../core/network/error_mapper.dart';
import '../../../core/network/interceptors.dart';
import '../../ride/data/models/ride_models.dart';
import 'models/booking_models.dart';

class BookingRemoteDataSource {
  const BookingRemoteDataSource(this._dio);
  final Dio _dio;

  /// POST /api/rides/estimate
  Future<EstimateResponseDto> estimate(EstimateRequestDto request) =>
      guardApi(() async {
        final r = await _dio.post<dynamic>(
          '/api/rides/estimate',
          data: request.toJson(),
          // Pure calculation: safe to retry on transient errors.
          options: Options(extra: {safeToRetryKey: true}),
        );
        return EstimateResponseDto.fromJson(asJsonMap(r));
      });

  /// POST /api/rides  (guarded by the Idempotency-Key header)
  Future<RideDto> createRide(
          CreateRideRequestDto request, String idempotencyKey) =>
      guardApi(() async {
        final r = await _dio.post<dynamic>(
          '/api/rides',
          data: request.toJson(),
          options: Options(headers: {idempotencyHeader: idempotencyKey}),
        );
        return RideDto.fromJson(asJsonMap(r));
      });

  /// GET /api/drivers/nearby
  Future<NearbyDriversResponseDto> nearbyDrivers({
    required double lat,
    required double lng,
    String? category,
  }) =>
      guardApi(() async {
        final r = await _dio.get<dynamic>('/api/drivers/nearby',
            queryParameters: {
              'lat': lat,
              'lng': lng,
              'category': ?category,
            });
        return NearbyDriversResponseDto.fromJson(asJsonMap(r));
      });
}
