import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// Every version of every mark. Rows are only added, except that a reason may
/// come later.
@DataClassName('MarkHistoryRow')
@TableIndex(name: 'mark_history_meal_date', columns: {#mealId, #date})
class MarkHistory extends Table {
  TextColumn get id => text()();
  TextColumn get mealId => text().references(Meals, #id)();
  TextColumn get date => text().map(const DateConverter())();
  DateTimeColumn get changedAt => dateTime()();
  TextColumn get status => text()();
  TextColumn get vendorId => text().nullable().references(Vendors, #id)();
  IntColumn get halfPlates => integer()();

  /// When it was planned for, in minutes after midnight, if known.
  IntColumn get minute => integer().nullable()();

  /// Marked by the app rather than the user.
  BoolColumn get isAutomatic => boolean().withDefault(const Constant(false))();

  /// The price of a plate, if it was not the usual one.
  IntColumn get pricePaise => integer().nullable()();

  /// Skipped, but still to be paid for.
  BoolColumn get isCharged => boolean().withDefault(const Constant(false))();

  TextColumn get reason => text().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
