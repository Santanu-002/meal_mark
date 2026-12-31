import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// The current mark of a meal on a date. It keeps its own vendor and plates,
/// so changing the meal later does not change the past.
@DataClassName('MealMarkRow')
class MealMarks extends Table {
  TextColumn get mealId => text().references(Meals, #id)();
  TextColumn get date => text().map(const DateConverter())();
  TextColumn get status => text()();
  TextColumn get vendorId => text().nullable().references(Vendors, #id)();
  IntColumn get halfPlates => integer()();

  /// When it was planned for, in minutes after midnight, if known.
  IntColumn get minute => integer().nullable()();

  /// Marked by the app rather than the user.
  BoolColumn get isAutomatic => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {mealId, date};
}
