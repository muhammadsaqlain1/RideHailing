import 'package:dio/dio.dart';

import '../../../core/network/error_mapper.dart';
import 'models/ride_models.dart';

class RideRemoteDataSource {
  const RideRemoteDataSource(this._dio);
  final Dio _dio;

  /// GET /api/rides/{id}
  Future<RideDto> getRide(String id) => guardApi(() async {
        final r = await _dio.get<dynamic>('/api/rides/$id');
        return RideDto.fromJson(asJsonMap(r));
      });

  /// POST /api/rides/{id}/cancel
  Future<RideDto> cancelRide(String id) => guardApi(() async {
        final r = await _dio.post<dynamic>('/api/rides/$id/cancel');
        return RideDto.fromJson(asJsonMap(r));
      });
}
