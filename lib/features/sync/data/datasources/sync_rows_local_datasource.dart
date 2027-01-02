import 'package:dartx/dartx.dart';
import 'package:flutter/foundation.dart';

import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/services/database/sync_account_db_service.dart';
import 'package:meal_mark/core/services/database/sync_queue_db_service.dart';
import 'package:meal_mark/core/services/database/sync_table_db_service.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';

/// Reads the queue, and fits in what the server sends. It works the same for
/// every table.
class SyncRowsLocalDataSource {
  const SyncRowsLocalDataSource(this._tables, this._queue, this._accounts);

  final SyncTableDbService _tables;
  final SyncQueueDbService _queue;
  final SyncAccountDbService _accounts;

  /// Lets every screen read again what another connection has changed.
  void reload() => _tables.reload();

  /// The number of the last change this device has.
  Future<int> getRevision(String ownerId) => _accounts.getRevision(ownerId);

  /// The meals in [rows] that are not archived.
  Set<String> mealIdsIn(List<SyncedRowModel> rows) => {
    for (final row in rows)
      if (_tables.isActiveMeal(row._tableRow)) row.key,
  };

  /// The next [limit] changes to send, in the order that the server needs.
  Future<List<SyncChangeModel>> nextChanges(String ownerId, int limit) =>
      _tables.transaction(
        () async => [
          for (final row in await _queue.getNext(ownerId, limit))
            SyncChangeModel(
              kind: row.kind,
              key: row.key,
              data: await _tables.read(row.kind, row.key),
              isAutomatic: row.isAutomatic,
              changedAt: DateTime.fromMillisecondsSinceEpoch(
                row.changedAt,
                isUtc: true,
              ),
              baseRevision: row.revision,
              changeNumber: row.changeNumber!,
            ),
        ],
      );

  /// Saves what the server has, all or nothing, and returns how many rows
  /// changed here. Rows that are waiting to be sent stay as they are, unless
  /// they were in [sent] and have not changed since.
  Future<int> save(
    String ownerId,
    List<SyncedRowModel> rows, {
    List<SyncChangeModel> sent = const [],
    int? revision,
  }) => _tables.transaction(() async {
    final sentByKey = sent.associateBy((change) => change.syncKey);
    final known = await _knownOf(ownerId, rows);
    final accepted = [
      for (final row in rows)
        if (_tables.has(row.kind) &&
            _isNews(row, known[row.syncKey], sentByKey[row.syncKey]))
          row,
    ];
    final changed = [
      for (final row in accepted)
        if (!_isSame(row, sentByKey[row.syncKey])) row._tableRow,
    ];
    await _tables.write(ownerId, changed);
    // After the triggers, which have just queued these rows.
    await _queue.save([
      for (final row in accepted)
        SyncRow(
          kind: row.kind,
          key: row.key,
          ownerId: ownerId,
          revision: row.revision,
          isAutomatic: row.isAutomatic,
          changedAt: row.changedAt.millisecondsSinceEpoch,
        ),
    ]);
    if (changed.isNotEmpty) await _deleteOrphans(ownerId);
    if (revision != null) await _accounts.saveRevision(ownerId, revision);
    return changed.length;
  });

  /// Has the server delete the [rows] that are not from this device, with the
  /// next sync. They never get here.
  Future<void> replace(
    String ownerId,
    List<SyncedRowModel> rows, {
    required int revision,
  }) => _tables.transaction(() async {
    // Everything this device has was noted when sync was turned on.
    final known = await _knownOf(ownerId, rows);
    final [own, others] = rows.partition(
      (row) => known.containsKey(row.syncKey),
    );
    await save(ownerId, own, revision: revision);

    final lastNumber = await _queue.getLastNumber();
    final changedAt = DateTime.now().millisecondsSinceEpoch;
    final deleted = others.where(
      (row) => row.data != null && _tables.has(row.kind),
    );
    await _queue.save([
      for (final (index, row) in deleted.indexed)
        SyncRow(
          kind: row.kind,
          key: row.key,
          ownerId: ownerId,
          revision: row.revision,
          changeNumber: lastNumber + index + 1,
          isAutomatic: false,
          changedAt: changedAt,
        ),
    ]);
  });

  /// Drops every note, once none of the rows are here.
  Future<void> forgetAll(String ownerId) => _queue.removeAll(ownerId);

  /// Drops the notes about rows that are not among the [rows] of the server. If
  /// they were deleted here, it does not have to know.
  Future<void> forgetUnknown(String ownerId, List<SyncedRowModel> rows) async {
    final onServer = {for (final row in rows) row.syncKey};
    final noted = await _queue.getAll(ownerId);
    await _queue.remove(
      noted.where((row) => !onServer.contains((row.kind, row.key))),
    );
  }

  /// Deletes what belongs to a meal or vendor that is gone, here and on the
  /// server. One phone may have marked a meal while another deleted it.
  Future<void> _deleteOrphans(String ownerId) async {
    final orphans = await _tables.findOrphans();
    for (final MapEntry(key: kind, value: rowIds) in orphans.entries) {
      // The triggers cannot tell whose it was.
      await _queue.queueRows(ownerId, kind, rowIds);
      await _tables.deleteRows(kind, rowIds);
    }
  }

  Future<Map<SyncKey, SyncRow>> _knownOf(
    String ownerId,
    List<SyncedRowModel> rows,
  ) async {
    if (rows.isEmpty) return const {};
    final known = await _queue.getWithKeys(ownerId, {
      for (final row in rows) row.key,
    });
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

  /// Sets [change] aside, unless it has changed since it was sent.
  Future<void> saveRefused(SyncChangeModel change, String error) =>
      _queue.saveRefused(
        change.kind,
        change.key,
        changeNumber: change.changeNumber,
        error: error,
      );

  /// Lets the server see again what it refused before.
  Future<void> retryRefused(String ownerId) => _queue.retryRefused(ownerId);

  /// Starts from nothing, for a new copy on the server.
  Future<void> restart(String ownerId) => _tables.transaction(() async {
    await _queue.removeAll(ownerId);
    await _queue.queueUnknown(ownerId);
    await _accounts.saveRevision(ownerId, 0);
  });
}

extension on SyncedRowModel {
  TableRow get _tableRow => (kind: kind, key: key, data: data);
}
