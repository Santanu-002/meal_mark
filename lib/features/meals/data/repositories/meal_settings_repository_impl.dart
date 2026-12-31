import 'package:meal_mark/features/meals/data/datasources/meal_settings_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_settings_repository.dart';

class MealSettingsRepositoryImpl implements MealSettingsRepository {
  const MealSettingsRepositoryImpl(this._local);

  final MealSettingsLocalDataSource _local;

  @override
  MealSettings getSettings(String ownerId) => _local.getSettings(ownerId);

  @override
  Future<void> saveSettings(String ownerId, MealSettings settings) =>
      _local.saveSettings(ownerId, settings);
}
