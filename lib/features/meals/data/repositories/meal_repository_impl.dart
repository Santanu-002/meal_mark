import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/repositories/meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  const MealRepositoryImpl(this._local);

  final MealLocalDataSource _local;

  @override
  Stream<List<Meal>> watchMeals(String ownerId) => _local.watchMeals(ownerId);

  @override
  Stream<List<Vendor>> watchVendors(String ownerId) =>
      _local.watchVendors(ownerId);

  @override
  Future<Result<Unit>> saveMeal(String ownerId, Meal meal) =>
      runCatchingUnit(() => _local.saveMeal(ownerId, meal));

  @override
  Future<Result<Unit>> saveVendor(
    String ownerId,
    Vendor vendor, {
    List<Meal> meals = const [],
  }) => runCatchingUnit(
    () => _local.saveSetup(ownerId, meals: meals, vendors: [vendor]),
  );

  @override
  Future<Result<Unit>> saveSetup(
    String ownerId, {
    required List<Meal> meals,
    required List<Vendor> vendors,
    List<HolidayRule> rules = const [],
  }) => runCatchingUnit(
    () =>
        _local.saveSetup(ownerId, meals: meals, vendors: vendors, rules: rules),
  );

  @override
  Future<Result<Unit>> reorderMeals(List<String> mealIds) =>
      runCatchingUnit(() => _local.reorderMeals(mealIds));

  @override
  Future<Result<Unit>> archiveMeal(String mealId) =>
      runCatchingUnit(() => _local.archiveMeal(mealId));

  @override
  Future<Result<Unit>> archiveVendor(String vendorId) =>
      runCatchingUnit(() => _local.archiveVendor(vendorId));
}
