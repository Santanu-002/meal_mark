import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// An account that syncs, with how many of its changes are [waiting], and how
/// many of those the server [refused].
typedef SyncAccountState = ({SyncAccountRow account, int waiting, int refused});

class SyncAccountDbService extends DbService {
  const SyncAccountDbService(super.db);

  Stream<SyncAccountState?> watch(String ownerId) =>
      _stateOf(ownerId).watchSingleOrNull();

  Future<SyncAccountState?> find(String ownerId) =>
      _stateOf(ownerId).getSingleOrNull();

  Selectable<SyncAccountState> _stateOf(String ownerId) => db
      .customSelect(
        '''
SELECT a.*, count(r.change_number) AS waiting, count(r.error) AS refused
FROM sync_accounts a LEFT JOIN sync_rows r
  ON r.owner_id = a.owner_id AND r.change_number IS NOT NULL
WHERE a.owner_id = ?1 GROUP BY a.owner_id''',
        variables: [Variable(ownerId)],
        // Triggers change the queue, which the database does not tell.
        readsFrom: {
          db.syncAccounts,
          db.syncRows,
          for (final table in db.syncTables) table.table,
        },
      )
      .map(
        (row) => (
          account: db.syncAccounts.map(row.data),
          waiting: row.read('waiting'),
          refused: row.read('refused'),
        ),
      );

  /// True if [ownerId] had no settings before.
  Future<bool> saveSettings(
    String ownerId, {
    required bool isOn,
    required String frequency,
  }) => db.transaction(() async {
    final settings = SyncAccountsCompanion(
      isOn: Value(isOn),
      frequency: Value(frequency),
    );
    if (await _update(ownerId, settings) > 0) return false;

    await db
        .into(db.syncAccounts)
        .insert(settings.copyWith(ownerId: Value(ownerId)));
    return true;
  });

  /// The number of the last change this device has.
  Future<int> getRevision(String ownerId) =>
      (db.select(db.syncAccounts)..where((row) => row.ownerId.equals(ownerId)))
          .map((row) => row.revision)
          .getSingle();

  Future<void> saveRevision(String ownerId, int revision) =>
      _update(ownerId, SyncAccountsCompanion(revision: Value(revision)));

  Future<void> saveSynced(String ownerId) =>
      _update(ownerId, SyncAccountsCompanion(syncedAt: Value(DateTime.now())));

  /// Lets no one else sync for [duration]. False if someone else already is.
  Future<bool> reserve(String ownerId, Duration duration) async {
    final now = DateTime.now();
    final reserved =
        await (db.update(db.syncAccounts)..where(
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

  Future<int> _update(String ownerId, SyncAccountsCompanion change) =>
      (db.update(
        db.syncAccounts,
      )..where((row) => row.ownerId.equals(ownerId))).write(change);
}
