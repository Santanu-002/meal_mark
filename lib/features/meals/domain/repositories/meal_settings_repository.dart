import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';

/// Keeps each user's [MealSettings] on this device.
abstract interface class MealSettingsRepository {
  MealSettings getSettings(String ownerId);

  Future<void> saveSettings(String ownerId, MealSettings settings);
}
