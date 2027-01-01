import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// What is noted about each synced row: which version the server has, and
/// whether it has to be sent.
class SyncQueueDbService extends DbService {
  const SyncQueueDbService(super.db);

  /// How many keys to look for in one statement.
  static const _maxKeys = 500;

  /// The next [limit] changes to send, oldest first. Vendors and meals come
  /// before everything that refers to them, or after it if they were deleted.
  Future<List<SyncRow>> getNext(String ownerId, int limit) =>
      (db.select(db.syncRows)
            ..where(
              (row) =>
                  row.ownerId.equals(ownerId) &
                  row.changeNumber.isNotNull() &
                  row.error.isNull(),
            )
            ..orderBy([
              (row) => OrderingTerm.asc(_isDeletedParent(row)),
              (row) => OrderingTerm.asc(
                row.kind.caseMatch(
                  when: {
                    for (final (index, table) in db.syncTables.indexed)
                      Constant(table.kind): Constant(index),
                  },
                ),
              ),
              (row) => OrderingTerm.asc(row.changeNumber),
            ])
            ..limit(limit))
          .get();

  Expression<bool> _isDeletedParent($SyncRowsTable row) {
    final mealIds = db.selectOnly(db.meals)..addColumns([db.meals.id]);
    final vendorIds = db.selectOnly(db.vendors)..addColumns([db.vendors.id]);
    return row.kind.equals(db.meals.actualTableName) &
            row.key.isNotInQuery(mealIds) |
        row.kind.equals(db.vendors.actualTableName) &
            row.key.isNotInQuery(vendorIds);
  }

  Future<List<SyncRow>> getAll(String ownerId) => _notesOf(ownerId).get();

  /// Everything with one of [keys], in any table, and maybe more than that.
  Future<List<SyncRow>> getWithKeys(String ownerId, Set<String> keys) {
    final query = _notesOf(ownerId);
    // A new phone gets far more keys than that.
    if (keys.length <= _maxKeys) query.where((row) => row.key.isIn(keys));
    return query.get();
  }

  SimpleSelectStatement<$SyncRowsTable, SyncRow> _notesOf(String ownerId) =>
      db.select(db.syncRows)..where((row) => row.ownerId.equals(ownerId));

  /// Zero if nothing is waiting.
  Future<int> getLastNumber() {
    final last = db.syncRows.changeNumber.max();
    final query = db.selectOnly(db.syncRows)..addColumns([last]);
    return query.map((row) => row.read(last) ?? 0).getSingle();
  }

  Future<void> save(Iterable<SyncRow> notes) => db.batch(
    (batch) => batch.insertAllOnConflictUpdate(
      db.syncRows,
      // Rows alone would skip the empty values instead of saving them.
      notes.map((note) => note.toCompanion(false)),
    ),
  );

  Future<void> remove(Iterable<SyncRow> notes) => db.batch((batch) {
    for (final note in notes) {
      batch.delete(db.syncRows, note);
    }
  });

  Future<void> removeAll(String ownerId) => (db.delete(
    db.syncRows,
  )..where((row) => row.ownerId.equals(ownerId))).go();

  /// Sets a change aside, unless the row has changed since.
  Future<void> saveRefused(
    String kind,
    String key, {
    required int changeNumber,
    required String error,
  }) =>
      (db.update(db.syncRows)..where(
            (row) =>
                row.kind.equals(kind) &
                row.key.equals(key) &
                row.changeNumber.equals(changeNumber),
          ))
          .write(SyncRowsCompanion(error: Value(error)));

  /// Lets the server see again what it refused before.
  Future<void> retryRefused(String ownerId) =>
      (db.update(db.syncRows)..where(
            (row) => row.ownerId.equals(ownerId) & row.error.isNotNull(),
          ))
          .write(const SyncRowsCompanion(error: Value(null)));

  /// Queues the rows of the table [kind] with these `rowid`s, as changed by the
  /// user.
  Future<void> queueRows(String ownerId, String kind, Set<int> rowIds) {
    final table = db.syncTables.firstWhere((table) => table.kind == kind);
    return db.customStatement(
      '''
INSERT INTO sync_rows (kind, key, owner_id, change_number, is_automatic, changed_at)
SELECT '$kind', ${table.keySqlFor('t')}, ?1,
  (SELECT ifnull(max(change_number), 0) FROM sync_rows) + row_number() OVER (ORDER BY t.rowid),
  0, ${SyncTable.now}
FROM $kind t WHERE t.rowid IN (${rowIds.join(', ')})
ON CONFLICT (kind, key) DO UPDATE SET
  owner_id = excluded.owner_id,
  is_automatic = excluded.is_automatic,
  change_number = excluded.change_number,
  changed_at = excluded.changed_at,
  error = NULL''',
      [ownerId],
    );
  }

  /// Queues everything that [ownerId] has now, whatever was sent before. While it
  /// belonged to a guest nothing was noted, and it may come from another account.
  Future<void> queueAgain(String ownerId) => db.transaction(() async {
    for (final table in db.syncTables) {
      await db.customStatement(
        "DELETE FROM sync_rows WHERE kind = '${table.kind}' AND key IN ("
        'SELECT ${table.keySqlFor('t')} FROM ${table.kind} t '
        'WHERE ${table.owner.sqlFor('t')} = ?)',
        [ownerId],
      );
    }
    await queueUnknown(ownerId);
  });

  /// Adds what [ownerId] has but was never noted, such as rows that were there
  /// before, or came from a guest. Does nothing for someone who does not sync.
  Future<void> queueUnknown(String ownerId) => db.transaction(() async {
    for (final table in db.syncTables) {
      await db.customStatement(
        '''
INSERT INTO sync_rows (kind, key, owner_id, change_number, is_automatic, changed_at)
SELECT '${table.kind}', ${table.keySqlFor('t')}, ?1,
  (SELECT ifnull(max(change_number), 0) FROM sync_rows) + row_number() OVER (ORDER BY t.rowid),
  ${table.automaticColumn ?? '0'}, ${SyncTable.now}
FROM ${table.kind} t
WHERE ${table.owner.sqlFor('t')} = ?1 AND ?1 IN (SELECT owner_id FROM sync_accounts)
ON CONFLICT DO NOTHING''',
        [ownerId],
      );
    }
  });
}
