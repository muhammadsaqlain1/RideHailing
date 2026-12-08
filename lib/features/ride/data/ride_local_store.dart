import 'package:shared_preferences/shared_preferences.dart';

/// Persists the id of the in-progress ride so it can be restored after the
/// app is killed.
class RideLocalStore {
  const RideLocalStore(this._prefs);
  final SharedPreferences _prefs;
  static const _key = 'active_ride_id';

  String? readActiveRideId() => _prefs.getString(_key);
  Future<void> saveActiveRideId(String id) => _prefs.setString(_key, id);
  Future<void> clear() => _prefs.remove(_key);
}
