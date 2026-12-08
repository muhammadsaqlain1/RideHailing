import '../auth_repository.dart';
import '../auth_session.dart';

class LoginUseCase {
  const LoginUseCase(this._repo);
  final AuthRepository _repo;
  Future<AuthSession> call(String name) => _repo.login(name.trim());
}

class RestoreSessionUseCase {
  const RestoreSessionUseCase(this._repo);
  final AuthRepository _repo;
  Future<AuthSession?> call() => _repo.restoreSession();
}

class LogoutUseCase {
  const LogoutUseCase(this._repo);
  final AuthRepository _repo;
  Future<void> call() => _repo.logout();
}
