import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/failures.dart';
import '../../../core/network/network_providers.dart';
import '../../../core/providers.dart';
import '../data/auth_remote_data_source.dart';
import '../data/auth_repository_impl.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_session.dart';
import '../domain/usecases/auth_usecases.dart';

final authRemoteProvider = Provider<AuthRemoteDataSource>((ref) =>
    ref.watch(envProvider).useMock
        ? const MockAuthRemoteDataSource()
        : DioAuthRemoteDataSource(ref.watch(dioProvider)));

final authRepositoryProvider = Provider<AuthRepository>((ref) =>
    AuthRepositoryImpl(
      remote: ref.watch(authRemoteProvider),
      tokenStorage: ref.watch(tokenStorageProvider),
      prefs: ref.watch(sharedPreferencesProvider),
    ));

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.unknown,
    this.session,
    this.isLoading = false,
    this.failure,
  });
  final AuthStatus status;
  final AuthSession? session;
  final bool isLoading;
  final Failure? failure;

  @override
  List<Object?> get props => [status, session, isLoading, failure];
}

/// Owns the auth lifecycle: restore on launch, login, logout.
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    Future.microtask(restore);
    return const AuthState();
  }

  AuthRepository get _repo => ref.read(authRepositoryProvider);

  Future<void> restore() async {
    final minSplash = Future<void>.delayed(ref.read(splashMinDurationProvider));
    AuthSession? session;
    try {
      session = await RestoreSessionUseCase(_repo)();
    } catch (_) {
      session = null; // unreadable storage → treat as logged out
    }
    await minSplash;
    state = session == null
        ? const AuthState(status: AuthStatus.unauthenticated)
        : AuthState(status: AuthStatus.authenticated, session: session);
  }

  Future<void> login(String name) async {
    if (state.isLoading) return; // guard against double taps
    state = AuthState(status: state.status, isLoading: true);
    try {
      final session = await LoginUseCase(_repo)(name);
      state = AuthState(status: AuthStatus.authenticated, session: session);
    } on Failure catch (f) {
      state = AuthState(status: AuthStatus.unauthenticated, failure: f);
    }
  }

  Future<void> logout() async {
    await LogoutUseCase(_repo)();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
