import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// Payments and everything else that changes what a vendor is owed, apart from
/// the meals.
@DataClassName('VendorEntryRow')
class VendorEntries extends Table {
  TextColumn get id => text()();
  TextColumn get vendorId => text().references(Vendors, #id)();
  TextColumn get kind => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get date => text().map(const DateConverter())();

  /// A payment for meals from this date on only.
  TextColumn get useFrom => text().map(const DateConverter()).nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
