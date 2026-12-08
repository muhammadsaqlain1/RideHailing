import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ride_hailing_app/core/errors/failures.dart';
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/features/auth/domain/auth_repository.dart';
import 'package:ride_hailing_app/features/auth/domain/auth_session.dart';
import 'package:ride_hailing_app/features/auth/presentation/auth_providers.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  const session = AuthSession(token: 't', userId: 'u', name: 'Sam');
  late MockAuthRepository repo;

  ProviderContainer make() {
    final c = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWithValue(repo),
      splashMinDurationProvider.overrideWithValue(Duration.zero),
    ]);
    addTearDown(c.dispose);
    return c;
  }

  setUp(() => repo = MockAuthRepository());

  test('restores a stored session on start', () async {
    when(() => repo.restoreSession()).thenAnswer((_) async => session);
    final c = make()..listen(authProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(authProvider).status, AuthStatus.authenticated);
  });

  test('goes unauthenticated when nothing is stored', () async {
    when(() => repo.restoreSession()).thenAnswer((_) async => null);
    final c = make()..listen(authProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(c.read(authProvider).status, AuthStatus.unauthenticated);
  });

  test('login success authenticates; failure surfaces a Failure', () async {
    when(() => repo.restoreSession()).thenAnswer((_) async => null);
    final c = make()..listen(authProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    when(() => repo.login(any())).thenThrow(const NetworkFailure());
    await c.read(authProvider.notifier).login('Sam');
    expect(c.read(authProvider).failure, isA<NetworkFailure>());

    when(() => repo.login('Sam')).thenAnswer((_) async => session);
    await c.read(authProvider.notifier).login('Sam');
    expect(c.read(authProvider).status, AuthStatus.authenticated);
  });
}
