import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// What a plate costs from a date on. Earlier prices stay, for earlier meals.
/// Prices with a weekday that start together are one menu.
@DataClassName('VendorPriceRow')
class VendorPrices extends Table {
  TextColumn get id => text()();
  TextColumn get vendorId => text().references(Vendors, #id)();

  /// Null for every meal without its own price.
  TextColumn get mealId => text().nullable().references(Meals, #id)();

  /// From 1 for Monday. Null for every day without its own price.
  IntColumn get weekday => integer().nullable()();
  TextColumn get startsOn => text().map(const DateConverter())();

  /// The last day it applies, if any.
  TextColumn get endsOn => text().map(const DateConverter()).nullable()();

  /// What is served.
  TextColumn get dish => text().nullable()();
  IntColumn get pricePaise => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
