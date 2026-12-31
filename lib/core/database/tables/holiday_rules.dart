import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// Days on which meals are off, or one meal is at another time.
@DataClassName('HolidayRuleRow')
class HolidayRules extends Table {
  TextColumn get id => text()();

  /// A user ID, or the guest's.
  TextColumn get ownerId => text()();

  /// Null for every meal.
  TextColumn get mealId => text().nullable().references(Meals, #id)();
  TextColumn get vendorId => text().nullable().references(Vendors, #id)();

  /// The dates, as JSON.
  TextColumn get dates => text()();

  /// The time instead of the usual one. Null means no meal.
  IntColumn get minute => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
