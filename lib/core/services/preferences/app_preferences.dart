import 'package:shared_preferences/shared_preferences.dart';

/// Typed access to everything the app keeps in [SharedPreferences].
class AppPreferences {
  const AppPreferences(this._prefs);

  static const _isGuestKey = 'is_guest';
  static const _profileKey = 'profile';
  static const _unsentNameKey = 'unsent_name';

  final SharedPreferences _prefs;

  /// Whether the user skipped sign-in.
  bool get isGuest => _prefs.getBool(_isGuestKey) ?? false;

  Future<void> setGuest({required bool isGuest}) =>
      _prefs.setBool(_isGuestKey, isGuest);

  /// The user's profile as JSON.
  String? profile(String userId) => _prefs.getString('${_profileKey}_$userId');

  Future<void> setProfile(String userId, String json) =>
      _prefs.setString('${_profileKey}_$userId', json);

  /// A name the user chose that the API does not have yet.
  String? unsentName(String userId) =>
      _prefs.getString('${_unsentNameKey}_$userId');

  Future<void> setUnsentName(String userId, String name) =>
      _prefs.setString('${_unsentNameKey}_$userId', name);

  Future<void> clearUnsentName(String userId) =>
      _prefs.remove('${_unsentNameKey}_$userId');
}
