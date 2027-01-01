import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// The log of the latest syncs.
class SyncRunDbService extends DbService {
  const SyncRunDbService(super.db);

  static const _logLength = 50;

  /// Latest first.
  Stream<List<SyncRunRow>> watch(String ownerId) =>
      (db.select(db.syncRuns)
            ..where((row) => row.ownerId.equals(ownerId))
            ..orderBy([(row) => OrderingTerm.desc(row.id)]))
          .watch();

  /// Adds a run that starts now, and returns its ID.
  Future<int> start(
    String ownerId,
    String cause, {
    required DateTime askedAt,
    required int attempt,
  }) => db.transaction(() async {
    final id = await db
        .into(db.syncRuns)
        .insert(
          SyncRunsCompanion.insert(
            ownerId: ownerId,
            cause: cause,
            attempt: attempt,
            createdAt: askedAt,
            startedAt: Value(DateTime.now()),
          ),
        );
    final latest = db.selectOnly(db.syncRuns)
      ..addColumns([db.syncRuns.id])
      ..where(db.syncRuns.ownerId.equals(ownerId))
      ..orderBy([OrderingTerm.desc(db.syncRuns.id)])
      ..limit(_logLength);
    await (db.delete(db.syncRuns)..where(
          (row) => row.ownerId.equals(ownerId) & row.id.isNotInQuery(latest),
        ))
        .go();
    return id;
  });

  Future<void> finish(
    int id, {
    required int sent,
    required int received,
    String? error,
    DateTime? retryAt,
  }) => (db.update(db.syncRuns)..where((row) => row.id.equals(id))).write(
    SyncRunsCompanion(
      finishedAt: Value(DateTime.now()),
      sent: Value(sent),
      received: Value(received),
      error: Value(error),
      retryAt: Value(retryAt),
    ),
  );

  Future<void> remove(int id) =>
      (db.delete(db.syncRuns)..where((row) => row.id.equals(id))).go();
}
