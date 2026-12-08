import 'package:uuid/uuid.dart';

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
