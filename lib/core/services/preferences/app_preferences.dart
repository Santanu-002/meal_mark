import 'package:shared_preferences/shared_preferences.dart';

/// Typed access to the simple settings kept in [SharedPreferences].
class AppPreferences {
  const AppPreferences(this._prefs);

  static const _isGuestKey = 'is_guest';

  final SharedPreferences _prefs;

  /// Whether the user skipped sign-in.
  bool get isGuest => _prefs.getBool(_isGuestKey) ?? false;

  Future<void> setGuest({required bool isGuest}) =>
      _prefs.setBool(_isGuestKey, isGuest);
}
