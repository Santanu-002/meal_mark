import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_queue.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';

/// Reads the queue, and fits in what the server sends. It works the same for
/// every table, from its columns.
class SyncRowsLocalDataSource {
  SyncRowsLocalDataSource(this._db)
    : _tables = _db.syncTables.associateBy((table) => table.kind);

  /// How many keys to look for in one statement.
  static const _maxKeys = 500;

  final AppDatabase _db;
  final Map<String, SyncTable> _tables;

  /// The number of the last change this device has.
  Future<int> getRevision(String ownerId) =>
      (_db.select(_db.syncAccounts)
            ..where((row) => row.ownerId.equals(ownerId)))
          .map((row) => row.revision)
          .getSingle();

  /// The meals in [rows] that are not archived.
  Set<String> mealIdsIn(List<SyncedRowModel> rows) => {
    for (final row in rows)
      if (row.kind == _db.meals.actualTableName &&
          row.data?[_db.meals.isArchived.name] == 0)
        row.key,
  };

  /// The next [limit] changes to send, oldest first. Vendors and meals come
  /// before everything that refers to them, or after it if they were deleted.
  Future<List<SyncChangeModel>> nextChanges(String ownerId, int limit) =>
      _db.transaction(() async {
        final kinds = _tables.keys.toList();
        final rows =
            await (_db.select(_db.syncRows)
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
                          for (final (index, kind) in kinds.indexed)
                            Constant(kind): Constant(index),
                        },
                      ),
                    ),
                    (row) => OrderingTerm.asc(row.changeNumber),
                  ])
                  ..limit(limit))
                .get();
        return [
          for (final row in rows)
            SyncChangeModel(
              kind: row.kind,
              key: row.key,
              data: await _read(_tables[row.kind]!, row.key),
              isAutomatic: row.isAutomatic,
              changedAt: DateTime.fromMillisecondsSinceEpoch(
                row.changedAt,
                isUtc: true,
              ),
              baseRevision: row.revision,
              changeNumber: row.changeNumber!,
            ),
        ];
      });

  Expression<bool> _isDeletedParent($SyncRowsTable row) {
    final mealIds = _db.selectOnly(_db.meals)..addColumns([_db.meals.id]);
    final vendorIds = _db.selectOnly(_db.vendors)..addColumns([_db.vendors.id]);
    return row.kind.equals(_db.meals.actualTableName) &
            row.key.isNotInQuery(mealIds) |
        row.kind.equals(_db.vendors.actualTableName) &
            row.key.isNotInQuery(vendorIds);
  }

  /// Null if the row was deleted.
  Future<Map<String, Object?>?> _read(SyncTable table, String key) async {
    final row = await _db
        .customSelect(
          'SELECT ${table.dataColumns.join(', ')} FROM ${table.kind} '
          'WHERE ${table.keyCondition}',
          variables: [
            for (final part in SyncTable.splitKey(key)) Variable(part),
          ],
        )
        .getSingleOrNull();
    return row?.data;
  }

  /// Saves what the server has, all or nothing, and returns how many rows
  /// changed here. Rows that are waiting to be sent stay as they are, unless
  /// they were in [sent] and have not changed since.
  Future<int> save(
    String ownerId,
    List<SyncedRowModel> rows, {
    List<SyncChangeModel> sent = const [],
    int? revision,
  }) => _db.transaction(() async {
    // Rows may arrive before the ones they refer to.
    await _db.customStatement('PRAGMA defer_foreign_keys = ON');

    final sentByKey = sent.associateBy((change) => change.syncKey);
    final known = await _knownOf(ownerId, rows);
    final accepted = [
      for (final row in rows)
        if (_tables.containsKey(row.kind) &&
            _isNews(row, known[row.syncKey], sentByKey[row.syncKey]))
          row,
    ];
    final changed = accepted.where(
      (row) => !_isSame(row, sentByKey[row.syncKey]),
    );
    await _db.batch((batch) {
      for (final row in changed) {
        _write(batch, ownerId, row);
      }
      // After the triggers, which have just queued these rows.
      batch.insertAllOnConflictUpdate(_db.syncRows, [
        for (final row in accepted)
          SyncRow(
            kind: row.kind,
            key: row.key,
            ownerId: ownerId,
            revision: row.revision,
            isAutomatic: row.isAutomatic,
            changedAt: row.changedAt.millisecondsSinceEpoch,
          ).toCompanion(false),
      ]);
    });
    if (changed.isNotEmpty) await _deleteOrphans(ownerId);
    if (revision != null) {
      await (_db.update(_db.syncAccounts)
            ..where((row) => row.ownerId.equals(ownerId)))
          .write(SyncAccountsCompanion(revision: Value(revision)));
    }
    return changed.length;
  });

  /// Has the server delete the [rows] that are not from this device, with the
  /// next sync. They never get here.
  Future<void> replace(
    String ownerId,
    List<SyncedRowModel> rows, {
    required int revision,
  }) => _db.transaction(() async {
    // Everything this device has was noted when sync was turned on.
    final known = await _knownOf(ownerId, rows);
    final [own, others] = rows.partition(
      (row) => known.containsKey(row.syncKey),
    );
    await save(ownerId, own, revision: revision);

    final last = _db.syncRows.changeNumber.max();
    final query = _db.selectOnly(_db.syncRows)..addColumns([last]);
    final lastNumber = await query.map((row) => row.read(last)).getSingle();
    final changedAt = DateTime.now().millisecondsSinceEpoch;
    final deleted = others.where(
      (row) => row.data != null && _tables.containsKey(row.kind),
    );
    await _db.batch(
      (batch) => batch.insertAllOnConflictUpdate(_db.syncRows, [
        for (final (index, row) in deleted.indexed)
          SyncRow(
            kind: row.kind,
            key: row.key,
            ownerId: ownerId,
            revision: row.revision,
            changeNumber: (lastNumber ?? 0) + index + 1,
            isAutomatic: false,
            changedAt: changedAt,
          ).toCompanion(false),
      ]),
    );
  });

  /// Drops the notes about rows that are not among the [rows] of the server. If
  /// they were deleted here, it does not have to know.
  Future<void> forgetUnknown(String ownerId, List<SyncedRowModel> rows) async {
    final onServer = {for (final row in rows) row.syncKey};
    final noted = await (_db.select(
      _db.syncRows,
    )..where((row) => row.ownerId.equals(ownerId))).get();
    await _db.batch((batch) {
      for (final row in noted) {
        if (!onServer.contains((row.kind, row.key))) {
          batch.delete(_db.syncRows, row);
        }
      }
    });
  }

  /// Deletes what belongs to a meal or vendor that is gone, here and on the
  /// server. One phone may have marked a meal while another deleted it.
  Future<void> _deleteOrphans(String ownerId) async {
    final orphans = await _db.customSelect('PRAGMA foreign_key_check').get();
    final rowIds = <String, Set<int>>{};
    for (final row in orphans) {
      rowIds.putIfAbsent(row.read('table'), () => {}).add(row.read('rowid'));
    }
    for (final MapEntry(key: kind, value: ids) in rowIds.entries) {
      final table = _tables[kind]!;
      final isOrphan = 't.rowid IN (${ids.join(', ')})';
      // The triggers cannot tell whose it was.
      await _db.queueRows(table, ownerId, where: isOrphan);
      await _db.customUpdate(
        'DELETE FROM $kind AS t WHERE $isOrphan',
        updates: {table.table},
        updateKind: UpdateKind.delete,
      );
    }
  }

  Future<Map<SyncKey, SyncRow>> _knownOf(
    String ownerId,
    List<SyncedRowModel> rows,
  ) async {
    if (rows.isEmpty) return const {};
    final query = _db.select(_db.syncRows)
      ..where((row) => row.ownerId.equals(ownerId));
    // A new phone gets far more keys than that.
    if (rows.length <= _maxKeys) {
      query.where((row) => row.key.isIn({for (final row in rows) row.key}));
    }
    final known = await query.get();
    return known.associateBy((row) => (row.kind, row.key));
  }

  bool _isNews(SyncedRowModel row, SyncRow? known, SyncChangeModel? sent) {
    final waiting = known?.changeNumber;
    return waiting == null
        ? known?.revision != row.revision
        : waiting == sent?.changeNumber;
  }

  bool _isSame(SyncedRowModel row, SyncChangeModel? sent) =>
      sent != null && mapEquals(row.data, sent.data);

  void _write(Batch batch, String ownerId, SyncedRowModel row) {
    final table = _tables[row.kind]!;
    final update = TableUpdate.onTable(table.table);
    final data = row.data;
    if (data == null) {
      batch.customStatement(
        'DELETE FROM ${table.kind} WHERE ${table.keyCondition}',
        SyncTable.splitKey(row.key),
        [update],
      );
      return;
    }

    final values = {
      // A column this version of the app does not have is left out.
      for (final column in table.dataColumns)
        if (data.containsKey(column)) column: data[column],
      if (table.owner == SyncOwner.row) table.owner.column: ownerId,
    };
    final columns = values.keys;
    batch.customStatement(
      'INSERT INTO ${table.kind} (${columns.join(', ')}) '
      'VALUES (${columns.map((_) => '?').join(', ')}) '
      'ON CONFLICT (${table.keyColumns.join(', ')}) DO UPDATE SET '
      '${columns.map((column) => '$column = excluded.$column').join(', ')}',
      values.values.toList(),
      [update],
    );
  }

  /// Sets [change] aside, unless it has changed since it was sent.
  Future<void> saveRefused(SyncChangeModel change, String error) =>
      (_db.update(_db.syncRows)..where(
            (row) =>
                row.kind.equals(change.kind) &
                row.key.equals(change.key) &
                row.changeNumber.equals(change.changeNumber),
          ))
          .write(SyncRowsCompanion(error: Value(error)));

  /// Lets the server see again what it refused before.
  Future<void> retryRefused(String ownerId) =>
      (_db.update(_db.syncRows)..where(
            (row) => row.ownerId.equals(ownerId) & row.error.isNotNull(),
          ))
          .write(const SyncRowsCompanion(error: Value(null)));

  /// Starts from nothing, for a new copy on the server.
  Future<void> restart(String ownerId) => _db.transaction(() async {
    await (_db.delete(
      _db.syncRows,
    )..where((row) => row.ownerId.equals(ownerId))).go();
    await _db.queueUnknown(ownerId);
    await (_db.update(_db.syncAccounts)
          ..where((row) => row.ownerId.equals(ownerId)))
        .write(const SyncAccountsCompanion(revision: Value(0)));
  });
}
