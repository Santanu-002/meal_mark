import 'package:meal_mark/core/services/preferences/app_preferences.dart';

/// Remembers on this device that the user skipped sign-in.
class AuthLocalDataSource {
  const AuthLocalDataSource(this._preferences);

  final AppPreferences _preferences;

  bool get isGuest => _preferences.isGuest;

  Future<void> setGuest({required bool isGuest}) =>
      _preferences.setGuest(isGuest: isGuest);
}
