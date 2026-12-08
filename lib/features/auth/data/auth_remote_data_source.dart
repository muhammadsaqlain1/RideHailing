import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../core/network/error_mapper.dart';

import '../domain/auth_session.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthSession> login(String name);
}

/// Mock login: no network, returns a fake token after a short delay.
class MockAuthRemoteDataSource implements AuthRemoteDataSource {
  const MockAuthRemoteDataSource({this.latency = const Duration(milliseconds: 400)});
  final Duration latency;

  @override
  Future<AuthSession> login(String name) async {
    await Future<void>.delayed(latency);
    return AuthSession(
      token: 'mock-token-${const Uuid().v4()}',
      userId: 'user-1',
      name: name.isEmpty ? 'Rider' : name,
    );
  }
}

/// Real login against `POST /api/auth/login` (used when USE_MOCK=false).
class DioAuthRemoteDataSource implements AuthRemoteDataSource {
  const DioAuthRemoteDataSource(this._dio);
  final Dio _dio;

  @override
  Future<AuthSession> login(String name) => guardApi(() async {
        final r = await _dio.post<dynamic>('/api/auth/login', data: {'name': name});
        final json = asJsonMap(r);
        return AuthSession(
          token: json['token'] as String,
          userId: json['user_id'] as String,
          name: (json['name'] as String?) ?? name,
        );
      });
}
