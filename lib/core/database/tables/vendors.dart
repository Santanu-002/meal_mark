import 'package:drift/drift.dart';

/// Where meals come from. The UI calls them providers.
@DataClassName('VendorRow')
class Vendors extends Table {
  TextColumn get id => text()();

  /// A user ID, or the guest's.
  TextColumn get ownerId => text()();
  TextColumn get name => text()();
  TextColumn get color => text()();
  TextColumn get icon => text()();

  /// Kept for past meals, and hidden everywhere else.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
