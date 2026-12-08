import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'config/env.dart';
import 'storage/token_storage.dart';

/// Core DI providers. Everything here can be overridden in tests.
final envProvider = Provider<Env>((_) => Env.fromEnvironment());

/// Must be overridden in `main()` with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (_) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final tokenStorageProvider = Provider<TokenStorage>((_) => SecureTokenStorage());

/// Minimum time the splash is shown (tests override this to zero).
final splashMinDurationProvider =
    Provider<Duration>((_) => const Duration(milliseconds: 900));
