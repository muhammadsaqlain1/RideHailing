import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../mock/mock_controls.dart';
import '../../mock/mock_http_adapter.dart';
import '../../mock/mock_ride_engine.dart';
import '../providers.dart';
import 'dio_client.dart';

/// Called when the API answers 401. Wired to logout in `main.dart`.
final onUnauthorizedProvider = Provider<void Function()>((_) => () {});

final mockControlsProvider = Provider<MockControls>((ref) {
  final c = MockControls();
  ref.onDispose(c.dispose);
  return c;
});

final mockEngineProvider = Provider<MockRideEngine>((ref) {
  final e = MockRideEngine(controls: ref.watch(mockControlsProvider));
  ref.onDispose(e.dispose);
  return e;
});

/// The single Dio instance. In mock mode its adapter is the fake backend, so
/// the whole interceptor chain still runs.
/// Base delay for exponential retry backoff (tests shrink it).
final retryBaseDelayProvider =
    Provider<Duration>((_) => const Duration(milliseconds: 400));

final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(envProvider);
  final dio = createDio(
    env: env,
    tokens: ref.watch(tokenStorageProvider),
    adapter:
        env.useMock ? MockHttpClientAdapter(ref.watch(mockEngineProvider)) : null,
    onUnauthorized: ref.read(onUnauthorizedProvider),
    retryBaseDelay: ref.watch(retryBaseDelayProvider),
  );
  ref.onDispose(dio.close);
  return dio;
});
