import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// A row of the table [kind]. Its [data] is null if it was deleted.
typedef TableRow = ({String kind, String key, Map<String, Object?>? data});

/// Reads and changes any synced table in the same way, from its columns.
class SyncTableDbService extends DbService {
  SyncTableDbService(super.db)
    : _tables = db.syncTables.associateBy((table) => table.kind);

  final Map<String, SyncTable> _tables;

  /// Which columns there are. The server has to know it.
  int get version => db.schemaVersion;

  /// A later version of the app may have more tables.
  bool has(String kind) => _tables.containsKey(kind);

  bool isActiveMeal(TableRow row) =>
      row.kind == db.meals.actualTableName &&
      row.data?[db.meals.isArchived.name] == 0;

  /// Null if the row was deleted.
  Future<Map<String, Object?>?> read(String kind, String key) async {
    final table = _tables[kind]!;
    final row = await db
        .customSelect(
          'SELECT ${table.dataColumns.join(', ')} FROM $kind '
          'WHERE ${table.keyCondition}',
          variables: [
            for (final part in SyncTable.splitKey(key)) Variable(part),
          ],
        )
        .getSingleOrNull();
    return row?.data;
  }

  /// Saves or deletes [rows] in any order. In a transaction they may come
  /// before the ones they refer to.
  Future<void> write(String ownerId, Iterable<TableRow> rows) async {
    await db.customStatement('PRAGMA defer_foreign_keys = ON');
    await db.batch((batch) {
      for (final row in rows) {
        _write(batch, ownerId, row);
      }
    });
  }

  void _write(Batch batch, String ownerId, TableRow row) {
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

  /// The `rowid`s in each table of what belongs to a row that is gone.
  Future<Map<String, Set<int>>> findOrphans() async {
    final orphans = await db.customSelect('PRAGMA foreign_key_check').get();
    final rowIds = <String, Set<int>>{};
    for (final row in orphans) {
      rowIds.putIfAbsent(row.read('table'), () => {}).add(row.read('rowid'));
    }
    return rowIds;
  }

  Future<void> deleteRows(String kind, Set<int> rowIds) => db.customUpdate(
    'DELETE FROM $kind WHERE rowid IN (${rowIds.join(', ')})',
    updates: {_tables[kind]!.table},
    updateKind: UpdateKind.delete,
  );

  /// Rows that do not name the owner go with the one they refer to.
  Future<void> moveAll({required String from, required String to}) =>
      db.transaction(() async {
        for (final table in db.syncTables) {
          if (table.owner != SyncOwner.row) continue;
          await db.customUpdate(
            'UPDATE ${table.kind} SET owner_id = ?1 WHERE owner_id = ?2',
            variables: [Variable(to), Variable(from)],
            updates: {table.table},
            updateKind: UpdateKind.update,
          );
        }
      });

  Future<void> deleteAll(String ownerId) => db.transaction(() async {
    // What refers to a row goes before it.
    for (final table in db.syncTables.reversed) {
      await db.customUpdate(
        'DELETE FROM ${table.kind} AS t WHERE ${table.owner.sqlFor('t')} = ?',
        variables: [Variable(ownerId)],
        updates: {table.table},
        updateKind: UpdateKind.delete,
      );
    }
  });

  /// Lets every screen read again what another connection has changed.
  void reload() => db.markTablesUpdated(db.allTables);
}
