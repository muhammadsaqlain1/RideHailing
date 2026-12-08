import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:ride_hailing_app/core/providers.dart';
import 'package:ride_hailing_app/core/storage/token_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<List<Override>> baseOverrides() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
    splashMinDurationProvider.overrideWithValue(Duration.zero),
  ];
}
