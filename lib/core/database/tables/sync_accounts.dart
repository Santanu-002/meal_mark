import 'package:drift/drift.dart';

/// How each account on this device syncs. One without a row was never asked.
@DataClassName('SyncAccountRow')
class SyncAccounts extends Table {
  TextColumn get ownerId => text()();
  BoolColumn get isOn => boolean()();
  TextColumn get frequency => text()();

  /// The server's number of the last change this device has.
  IntColumn get revision => integer().withDefault(const Constant(0))();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  /// Until then no one else may sync, unless whoever does finishes earlier.
  DateTimeColumn get reservedUntil => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {ownerId};
}
