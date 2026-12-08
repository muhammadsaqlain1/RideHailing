import 'auth_session.dart';

abstract interface class AuthRepository {
  /// Logs in and persists the session. Throws a `Failure` on error.
  Future<AuthSession> login(String name);

  /// Returns the stored session, or null when logged out.
  Future<AuthSession?> restoreSession();

  Future<void> logout();
}
