import 'package:shared_preferences/shared_preferences.dart';

/// Typed access to the simple settings kept in [SharedPreferences].
class AppPreferences {
  const AppPreferences(this._prefs);

  static const _isGuestKey = 'is_guest';
  static const _hasFinishedSetupKey = 'has_finished_setup';
  static const _launchesKey = 'launches';

  final SharedPreferences _prefs;

  /// Whether the user skipped sign-in.
  bool get isGuest => _prefs.getBool(_isGuestKey) ?? false;

  Future<void> setGuest({required bool isGuest}) =>
      _prefs.setBool(_isGuestKey, isGuest);

  /// Whether first-time setup (Welcome and Survey) has finished on this device.
  bool get hasFinishedSetup => _prefs.getBool(_hasFinishedSetupKey) ?? false;

  Future<void> markSetupFinished() =>
      _prefs.setBool(_hasFinishedSetupKey, true);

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

  /// How many times the app was opened.
  int get launches => _prefs.getInt(_launchesKey) ?? 0;

  Future<void> setLaunches(int launches) =>
      _prefs.setInt(_launchesKey, launches);

  /// When the user last closed [banner], and in which launch.
  ({DateTime at, int launch})? bannerClosing(String banner) {
    final at = _prefs.getInt(_closedAtKey(banner));
    final launch = _prefs.getInt(_closedInKey(banner));
    return at == null || launch == null
        ? null
        : (at: DateTime.fromMillisecondsSinceEpoch(at), launch: launch);
  }

  Future<void> setBannerClosing(
    String banner, {
    required DateTime at,
    required int launch,
  }) async {
    await _prefs.setInt(_closedAtKey(banner), at.millisecondsSinceEpoch);
    await _prefs.setInt(_closedInKey(banner), launch);
  }

  static String _closedAtKey(String banner) => 'banner_closed_at_$banner';

  static String _closedInKey(String banner) => 'banner_closed_in_$banner';

  static String _openedKey(String ownerId) => 'account_opened_$ownerId';

  static String _settingsKey(String ownerId) => 'meal_settings_$ownerId';

  static String _draftKey(String ownerId) => 'survey_draft_$ownerId';
}
