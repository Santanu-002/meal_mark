import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_queue.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';

/// Keeps how each account syncs on this device, and a log of it.
class SyncAccountLocalDataSource {
  const SyncAccountLocalDataSource(this._db, this._preferences);

  static const _logLength = 50;

  final AppDatabase _db;
  final AppPreferences _preferences;

  bool isOpened(String ownerId) => _preferences.isAccountOpened(ownerId);

  Future<void> saveOpened(String ownerId) =>
      _preferences.setAccountOpened(ownerId);

  Future<T> transaction<T>(Future<T> Function() action) =>
      _db.transaction(action);

  /// Lets every screen read again what another connection has changed.
  void reload() => _db.markTablesUpdated(_db.allTables);

  Stream<SyncStatus?> watchStatus(String ownerId) =>
      _status(ownerId).watchSingleOrNull().distinct();

  Future<SyncStatus?> getStatus(String ownerId) =>
      _status(ownerId).getSingleOrNull();

  Selectable<SyncStatus> _status(String ownerId) => _db
      .customSelect(
        '''
SELECT a.*, count(r.change_number) AS waiting, count(r.error) AS refused
FROM sync_accounts a LEFT JOIN sync_rows r
  ON r.owner_id = a.owner_id AND r.change_number IS NOT NULL
WHERE a.owner_id = ?1 GROUP BY a.owner_id''',
        variables: [Variable(ownerId)],
        // Triggers change the queue, which the database does not tell.
        readsFrom: {
          _db.syncAccounts,
          _db.syncRows,
          for (final table in _db.syncTables) table.table,
        },
      )
      .map((row) {
        final account = _db.syncAccounts.map(row.data);
        return SyncStatus(
          isOn: account.isOn,
          frequency: SyncFrequency.values.byName(account.frequency),
          syncedAt: account.syncedAt,
          waiting: row.read('waiting'),
          refused: row.read('refused'),
        );
      });

  Future<void> saveSettings(
    String ownerId, {
    required bool isOn,
    required SyncFrequency frequency,
  }) => _db.transaction(() async {
    final settings = SyncAccountsCompanion(
      isOn: Value(isOn),
      frequency: Value(frequency.name),
    );
    if (await _update(ownerId, settings) > 0) return;

    await _db
        .into(_db.syncAccounts)
        .insert(settings.copyWith(ownerId: Value(ownerId)));
    // What was there before nothing was noted.
    await _db.queueUnknown(ownerId);
  });

  /// Lets no one else sync for [duration]. False if someone else already is.
  Future<bool> reserve(String ownerId, Duration duration) async {
    final now = DateTime.now();
    final reserved =
        await (_db.update(_db.syncAccounts)..where(
              (row) =>
                  row.ownerId.equals(ownerId) &
                  (row.reservedUntil.isNull() |
                      row.reservedUntil.isSmallerThanValue(now)),
            ))
            .write(
              SyncAccountsCompanion(reservedUntil: Value(now.add(duration))),
            );
    return reserved > 0;
  }

  Future<void> extend(String ownerId, Duration duration) => _update(
    ownerId,
    SyncAccountsCompanion(reservedUntil: Value(DateTime.now().add(duration))),
  );

  Future<void> release(String ownerId) =>
      _update(ownerId, const SyncAccountsCompanion(reservedUntil: Value(null)));

  Future<void> saveSynced(String ownerId) =>
      _update(ownerId, SyncAccountsCompanion(syncedAt: Value(DateTime.now())));

  Future<int> _update(String ownerId, SyncAccountsCompanion change) =>
      (_db.update(
        _db.syncAccounts,
      )..where((row) => row.ownerId.equals(ownerId))).write(change);

  Stream<List<SyncRun>> watchRuns(String ownerId) =>
      (_db.select(_db.syncRuns)
            ..where((row) => row.ownerId.equals(ownerId))
            ..orderBy([(row) => OrderingTerm.desc(row.id)]))
          .watch()
          .map((rows) => [for (final row in rows) row._toEntity()])
          .distinctLists;

  /// Adds a run that starts now to the log, and returns its ID.
  Future<int> startRun(
    String ownerId,
    SyncCause cause, {
    required DateTime askedAt,
    required int attempt,
  }) => _db.transaction(() async {
    final id = await _db
        .into(_db.syncRuns)
        .insert(
          SyncRunsCompanion.insert(
            ownerId: ownerId,
            cause: cause.name,
            attempt: attempt,
            createdAt: askedAt,
            startedAt: Value(DateTime.now()),
          ),
        );
    final latest = _db.selectOnly(_db.syncRuns)
      ..addColumns([_db.syncRuns.id])
      ..where(_db.syncRuns.ownerId.equals(ownerId))
      ..orderBy([OrderingTerm.desc(_db.syncRuns.id)])
      ..limit(_logLength);
    await (_db.delete(_db.syncRuns)..where(
          (row) => row.ownerId.equals(ownerId) & row.id.isNotInQuery(latest),
        ))
        .go();
    return id;
  });

  Future<void> finishRun(
    int id, {
    required int sent,
    required int received,
    String? error,
    DateTime? retryAt,
  }) => (_db.update(_db.syncRuns)..where((row) => row.id.equals(id))).write(
    SyncRunsCompanion(
      finishedAt: Value(DateTime.now()),
      sent: Value(sent),
      received: Value(received),
      error: Value(error),
      retryAt: Value(retryAt),
    ),
  );

  Future<void> removeRun(int id) =>
      (_db.delete(_db.syncRuns)..where((row) => row.id.equals(id))).go();
}

extension on SyncRunRow {
  SyncRun _toEntity() => SyncRun(
    id: id,
    cause: SyncCause.values.byName(cause),
    attempt: attempt,
    createdAt: createdAt,
    startedAt: startedAt,
    finishedAt: finishedAt,
    sent: sent,
    received: received,
    error: error,
    retryAt: retryAt,
  );
}
