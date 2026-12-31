import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// How a vendor is paid. Vendors without a row are not paid through the app.
@DataClassName('PaymentTermsRow')
class PaymentTermsTable extends Table {
  @override
  String get tableName => 'payment_terms';

  TextColumn get vendorId => text().references(Vendors, #id)();
  TextColumn get charging => text()();

  /// The amount of each bill, if it is fixed.
  IntColumn get fixedPaise => integer().nullable()();
  BoolColumn get paysInAdvance => boolean()();
  TextColumn get cycle => text()();

  /// Any day on which a bill starts.
  TextColumn get billFrom => text().map(const DateConverter())();
  IntColumn get cycleDays => integer()();

  /// Meals before it do not count.
  TextColumn get countFrom => text().map(const DateConverter())();

  /// Bills that start before it have their fixed amount already.
  TextColumn get fixedFrom => text().map(const DateConverter())();

  @override
  Set<Column<Object>> get primaryKey => {vendorId};
}
