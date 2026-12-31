import 'package:drift/drift.dart';

/// A log of the latest syncs, without any meals or payments.
@DataClassName('SyncRunRow')
class SyncRuns extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get ownerId => text()();

  /// What asked for it, such as a change or the user.
  TextColumn get cause => text()();

  /// From 1, and one more each time it is tried again.
  IntColumn get attempt => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get startedAt => dateTime().nullable()();
  DateTimeColumn get finishedAt => dateTime().nullable()();
  IntColumn get sent => integer().withDefault(const Constant(0))();
  IntColumn get received => integer().withDefault(const Constant(0))();
  TextColumn get error => text().nullable()();
  DateTimeColumn get retryAt => dateTime().nullable()();
}
