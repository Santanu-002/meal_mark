import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// What a meal looks like on each weekday. Every meal has all seven.
@DataClassName('MealDayRow')
class MealDays extends Table {
  TextColumn get mealId => text().references(Meals, #id)();

  /// From 1 for Monday to 7 for Sunday, as in [DateTime.weekday].
  IntColumn get weekday => integer()();
  TextColumn get vendorId => text().nullable().references(Vendors, #id)();

  /// Minutes after midnight, if known.
  IntColumn get minute => integer().nullable()();
  BoolColumn get isOff => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {mealId, weekday};
}
