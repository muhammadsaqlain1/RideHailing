// ignore_for_file: prefer_initializing_formals
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/storage/token_storage.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_session.dart';
import 'auth_remote_data_source.dart';

/// Token goes to secure storage; non-sensitive profile bits to prefs.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required TokenStorage tokenStorage,
    required SharedPreferences prefs,
  })  : _remote = remote,
        _tokens = tokenStorage,
        _prefs = prefs;

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokens;
  final SharedPreferences _prefs;

  static const _nameKey = 'user_name';
  static const _idKey = 'user_id';

  @override
  Future<AuthSession> login(String name) async {
    final session = await _remote.login(name);
    await _tokens.write(session.token);
    await _prefs.setString(_nameKey, session.name);
    await _prefs.setString(_idKey, session.userId);
    return session;
  }

  @override
  Future<AuthSession?> restoreSession() async {
    final token = await _tokens.read();
    if (token == null || token.isEmpty) return null;
    return AuthSession(
      token: token,
      userId: _prefs.getString(_idKey) ?? 'user-1',
      name: _prefs.getString(_nameKey) ?? 'Rider',
    );
  }

  @override
  Future<void> logout() async {
    await _tokens.delete();
    await _prefs.remove(_nameKey);
    await _prefs.remove(_idKey);
  }
}
