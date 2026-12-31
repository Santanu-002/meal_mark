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

  /// The unfinished survey of [ownerId], as JSON.
  String? surveyDraft(String ownerId) => _prefs.getString(_draftKey(ownerId));

  Future<void> setSurveyDraft(String ownerId, String draft) =>
      _prefs.setString(_draftKey(ownerId), draft);

  Future<void> removeSurveyDraft(String ownerId) =>
      _prefs.remove(_draftKey(ownerId));

  /// How [ownerId] likes to see their meals, as JSON.
  String? mealSettings(String ownerId) =>
      _prefs.getString(_settingsKey(ownerId));

  Future<void> setMealSettings(String ownerId, String settings) =>
      _prefs.setString(_settingsKey(ownerId), settings);

  /// Whether [ownerId]'s meals were looked for on the server.
  bool isAccountOpened(String ownerId) =>
      _prefs.getBool(_openedKey(ownerId)) ?? false;

  Future<void> setAccountOpened(String ownerId) =>
      _prefs.setBool(_openedKey(ownerId), true);

  static String _openedKey(String ownerId) => 'account_opened_$ownerId';

  static String _settingsKey(String ownerId) => 'meal_settings_$ownerId';

  static String _draftKey(String ownerId) => 'survey_draft_$ownerId';
}
