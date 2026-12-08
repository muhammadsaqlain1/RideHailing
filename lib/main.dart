import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/network/network_providers.dart';
import 'core/providers.dart';
import 'features/auth/presentation/auth_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      // Composition root: an API 401 logs the user out.
      onUnauthorizedProvider.overrideWith(
        (ref) => () => ref.read(authProvider.notifier).logout(),
      ),
    ],
    child: const RideApp(),
  ));
}
