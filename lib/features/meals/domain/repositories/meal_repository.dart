import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

/// The user's meals and vendors. The streams include archived ones, which past
/// marks still need.
abstract interface class MealRepository {
  /// In the user's order.
  Stream<List<Meal>> watchMeals(String ownerId);

  Stream<List<Vendor>> watchVendors(String ownerId);

  /// Adds or changes [meal]. A new one goes last.
  Future<Result<Unit>> saveMeal(String ownerId, Meal meal);

  /// Adds or changes [vendor], together with the [meals] it changes.
  Future<Result<Unit>> saveVendor(
    String ownerId,
    Vendor vendor, {
    List<Meal> meals = const [],
  });

  /// Saves meals, vendors and days off together.
  Future<Result<Unit>> saveSetup(
    String ownerId, {
    required List<Meal> meals,
    required List<Vendor> vendors,
    List<HolidayRule> rules = const [],
  });

  Future<Result<Unit>> reorderMeals(List<String> mealIds);

  Future<Result<Unit>> archiveMeal(String mealId);

  /// Also removes the vendor from every meal's plan.
  Future<Result<Unit>> archiveVendor(String vendorId);
}
