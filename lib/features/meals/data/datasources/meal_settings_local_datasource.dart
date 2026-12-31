import 'dart:convert';
import 'dart:developer';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/data/models/meal_settings_model.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';

class MealSettingsLocalDataSource {
  const MealSettingsLocalDataSource(this._preferences);

  final AppPreferences _preferences;

  /// The defaults if none are saved, or they can no longer be read.
  MealSettings getSettings(String ownerId) {
    final settings = _preferences.mealSettings(ownerId);
    if (settings == null) return const MealSettings();
    try {
      return MealSettingsModel.fromJson(jsonDecode(settings) as Json)
          .toEntity();
    } catch (error, stackTrace) {
      log('Unreadable settings', error: error, stackTrace: stackTrace);
      return const MealSettings();
    }
  }

  /// Leaves [to] alone if it has its own.
  Future<void> copySettings({required String from, required String to}) async {
    final settings = _preferences.mealSettings(from);
    if (settings == null || _preferences.mealSettings(to) != null) return;
    await _preferences.setMealSettings(to, settings);
  }

  Future<void> saveSettings(String ownerId, MealSettings settings) =>
      _preferences.setMealSettings(
        ownerId,
        jsonEncode(MealSettingsModel.fromEntity(settings)),
      );
}
