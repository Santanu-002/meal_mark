import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';

/// Notes in [SyncRows] what has to be sent.
extension SyncQueue on AppDatabase {
  static const _next =
      '(SELECT ifnull(max(change_number), 0) + 1 FROM sync_rows)';
  static const _now = "CAST(unixepoch('subsec') * 1000 AS INTEGER)";

  /// Makes every later change to a synced table add its row to the queue, in
  /// the same transaction. The triggers last until the database closes, so a
  /// later version of the app never finds old ones.
  Future<void> watchSyncTables() async {
    for (final table in syncTables) {
      final isChanged = [
        for (final column in table.table.$columns)
          'NEW.${column.name} IS NOT OLD.${column.name}',
      ].join(' OR ');

      await _createTrigger(
        table,
        'INSERT',
        row: 'NEW',
        isAutomatic: _automaticRow(table) ?? table.automaticInsert,
      );
      await _createTrigger(
        table,
        'UPDATE',
        row: 'NEW',
        isAutomatic: _automaticRow(table) ?? _isOnlyProgress(table),
        condition: isChanged,
      );
      await _createTrigger(table, 'DELETE', row: 'OLD', isAutomatic: '0');
    }
  }

  Future<void> _createTrigger(
    SyncTable table,
    String event, {
    required String row,
    required String isAutomatic,
    String condition = '1',
  }) {
    // What the user did still counts if the app changes the row before it is
    // sent, unless the row itself says who made it.
    final merged = table.automaticColumn == null
        ? 'iif(change_number IS NULL, excluded.is_automatic, '
              'min(is_automatic, excluded.is_automatic))'
        : 'excluded.is_automatic';
    final owner = table.owner.sqlFor(row);

    return customStatement('''
CREATE TEMP TRIGGER sync_${table.kind}_${event.toLowerCase()}
AFTER $event ON main.${table.kind}
WHEN ($condition) AND $owner IN (SELECT owner_id FROM sync_accounts)
BEGIN
  INSERT INTO sync_rows (kind, key, owner_id, change_number, is_automatic, changed_at)
  VALUES ('${table.kind}', ${table.keySqlFor(row)}, $owner, $_next, $isAutomatic, $_now)
  ON CONFLICT (kind, key) DO UPDATE SET
    owner_id = excluded.owner_id,
    is_automatic = $merged,
    change_number = excluded.change_number,
    changed_at = excluded.changed_at,
    error = NULL;
END''');
  }

  String? _automaticRow(SyncTable table) =>
      table.automaticColumn == null ? null : 'NEW.${table.automaticColumn}';

  /// Whether nothing but the app's own progress has changed.
  String _isOnlyProgress(SyncTable table) {
    final progress = table.progressColumn;
    if (progress == null) return '0';
    return [
      'NEW.$progress IS NOT NULL',
      'OLD.$progress IS NOT NULL',
      for (final column in table.table.$columns)
        if (column.name != progress) 'NEW.${column.name} IS OLD.${column.name}',
    ].join(' AND ');
  }

  /// Queues the rows of [table] that match [where], as changed by the user. They
  /// are called `t` there.
  Future<void> queueRows(
    SyncTable table,
    String ownerId, {
    required String where,
  }) => customStatement(
    '''
INSERT INTO sync_rows (kind, key, owner_id, change_number, is_automatic, changed_at)
SELECT '${table.kind}', ${table.keySqlFor('t')}, ?1,
  (SELECT ifnull(max(change_number), 0) FROM sync_rows) + row_number() OVER (ORDER BY t.rowid),
  0, $_now
FROM ${table.kind} t WHERE $where
ON CONFLICT (kind, key) DO UPDATE SET
  owner_id = excluded.owner_id,
  is_automatic = excluded.is_automatic,
  change_number = excluded.change_number,
  changed_at = excluded.changed_at,
  error = NULL''',
    [ownerId],
  );

  /// Queues everything that [ownerId] has now, whatever was sent before. While it
  /// belonged to a guest nothing was noted, and it may come from another account.
  Future<void> queueAgain(String ownerId) => transaction(() async {
    for (final table in syncTables) {
      await customStatement(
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
  Future<void> queueUnknown(String ownerId) => transaction(() async {
    for (final table in syncTables) {
      await customStatement(
        '''
INSERT INTO sync_rows (kind, key, owner_id, change_number, is_automatic, changed_at)
SELECT '${table.kind}', ${table.keySqlFor('t')}, ?1,
  (SELECT ifnull(max(change_number), 0) FROM sync_rows) + row_number() OVER (ORDER BY t.rowid),
  ${table.automaticColumn ?? '0'}, $_now
FROM ${table.kind} t
WHERE ${table.owner.sqlFor('t')} = ?1 AND ?1 IN (SELECT owner_id FROM sync_accounts)
ON CONFLICT DO NOTHING''',
        [ownerId],
      );
    }
  });
}
