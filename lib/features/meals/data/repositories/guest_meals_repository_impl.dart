import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_settings_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/repositories/guest_meals_repository.dart';

class GuestMealsRepositoryImpl implements GuestMealsRepository {
  const GuestMealsRepositoryImpl(this._local, this._settings);

  final GuestMealsLocalDataSource _local;
  final MealSettingsLocalDataSource _settings;

  @override
  Future<Result<Unit>> moveToEmptyAccount(String userId) =>
      runCatchingUnit(() async {
        if ((await _local.getAllMealIds(Guest.id)).isEmpty ||
            (await _local.getMealIds(userId)).isNotEmpty) {
          return;
        }
        await _local.move(from: Guest.id, to: userId);
        await _settings.copySettings(from: Guest.id, to: userId);
      });

  @override
  Future<Result<Unit>> moveToGuest(String userId) => runCatchingUnit(() async {
    if ((await _local.getAllMealIds(userId)).isEmpty) return;
    await _local.move(from: userId, to: Guest.id);
    await _settings.copySettings(from: userId, to: Guest.id);
  });

  @override
  Future<Result<Set<String>>> getMealIds(String ownerId) =>
      runCatching(() => _local.getMealIds(ownerId));

  @override
  Future<Result<bool>> hasAny(Set<String> ids) => runCatching(
    () async => (await _local.getAllMealIds(Guest.id)).any(ids.contains),
  );

  @override
  Future<Result<Unit>> delete(String ownerId) =>
      runCatchingUnit(() => _local.delete(ownerId));

  @override
  Stream<bool> watchHasMeals() => _local.watchHasMeals(Guest.id);

  @override
  Future<Result<Unit>> replaceAccountMeals(String userId) =>
      runCatchingUnit(() async {
        await _local.replace(from: Guest.id, to: userId);
        await _settings.saveSettings(userId, _settings.getSettings(Guest.id));
      });

  @override
  Future<Result<Unit>> dismiss() => delete(Guest.id);
}
