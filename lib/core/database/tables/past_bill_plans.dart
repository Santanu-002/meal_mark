import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

/// How often bills came before that changed, so that old bills keep their
/// dates.
@DataClassName('PastBillPlanRow')
class PastBillPlans extends Table {
  TextColumn get vendorId => text().references(Vendors, #id)();

  /// The last day of its last bill.
  TextColumn get until => text().map(const DateConverter())();
  TextColumn get cycle => text()();

  /// Any day on which a bill starts.
  TextColumn get billFrom => text().map(const DateConverter())();
  IntColumn get cycleDays => integer()();

  @override
  Set<Column<Object>> get primaryKey => {vendorId, until};
}
