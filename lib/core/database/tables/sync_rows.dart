import 'package:drift/drift.dart';

/// What the server knows about each synced row, and whether it has to be sent.
/// Triggers fill it, so that nothing that changes a table can forget it.
@DataClassName('SyncRow')
@TableIndex(name: 'sync_rows_change_number', columns: {#changeNumber})
class SyncRows extends Table {
  /// The name of its table.
  TextColumn get kind => text()();

  /// Its primary key.
  TextColumn get key => text()();
  TextColumn get ownerId => text()();

  /// The server's number of the version it is based on, or 0 if there is none.
  IntColumn get revision => integer().withDefault(const Constant(0))();

  /// Its place in the queue. Null if the server has this version.
  IntColumn get changeNumber => integer().nullable()();

  /// Changed by the app rather than the user.
  BoolColumn get isAutomatic => boolean()();

  /// In milliseconds, because the later of two changes wins.
  IntColumn get changedAt => integer()();

  /// Why the server refused it. It waits until it changes or the app opens.
  TextColumn get error => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {kind, key};
}
