import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/database/sync_account_db_service.dart';
import 'package:meal_mark/core/services/database/sync_queue_db_service.dart';
import 'package:meal_mark/core/services/database/sync_run_db_service.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';

/// Keeps how each account syncs on this device, and a log of it.
class SyncAccountLocalDataSource {
  const SyncAccountLocalDataSource(
    this._accounts,
    this._runs,
    this._queue,
    this._preferences,
  );

  final SyncAccountDbService _accounts;
  final SyncRunDbService _runs;
  final SyncQueueDbService _queue;
  final AppPreferences _preferences;

  /// Whether no other account was used here since.
  bool isLastOpened(String ownerId) => _preferences.openedAccount == ownerId;

  Future<void> saveOpened(String ownerId) =>
      _preferences.setOpenedAccount(ownerId);

  Future<T> transaction<T>(Future<T> Function() action) =>
      _accounts.transaction(action);

  Stream<SyncStatus?> watchStatus(String ownerId) =>
      _accounts.watch(ownerId).map((state) => state?._toEntity()).distinct();

  Future<SyncStatus?> getStatus(String ownerId) async =>
      (await _accounts.find(ownerId))?._toEntity();

  Future<void> saveSettings(
    String ownerId, {
    required bool isOn,
    required SyncFrequency frequency,
  }) => _accounts.transaction(() async {
    final isNew = await _accounts.saveSettings(
      ownerId,
      isOn: isOn,
      frequency: frequency.name,
    );
    // What was there before nothing was noted.
    if (isNew) await _queue.queueUnknown(ownerId);
  });

  /// Lets no one else sync for [duration]. False if someone else already is.
  Future<bool> reserve(String ownerId, Duration duration) =>
      _accounts.reserve(ownerId, duration);

  Future<void> extend(String ownerId, Duration duration) =>
      _accounts.extend(ownerId, duration);

  Future<void> release(String ownerId) => _accounts.release(ownerId);

  Future<void> saveSynced(String ownerId) => _accounts.saveSynced(ownerId);

  Stream<List<SyncRun>> watchRuns(String ownerId) => _runs
      .watch(ownerId)
      .map((rows) => [for (final row in rows) row._toEntity()])
      .distinctLists;

  /// Adds a run that starts now to the log, and returns its ID.
  Future<int> startRun(
    String ownerId,
    SyncCause cause, {
    required DateTime askedAt,
    required int attempt,
  }) => _runs.start(ownerId, cause.name, askedAt: askedAt, attempt: attempt);

  Future<void> finishRun(
    int id, {
    required int sent,
    required int received,
    String? error,
    DateTime? retryAt,
  }) => _runs.finish(
    id,
    sent: sent,
    received: received,
    error: error,
    retryAt: retryAt,
  );

  Future<void> removeRun(int id) => _runs.remove(id);
}

extension on SyncAccountState {
  SyncStatus _toEntity() => SyncStatus(
    isOn: account.isOn,
    frequency: SyncFrequency.values.byName(account.frequency),
    syncedAt: account.syncedAt,
    waiting: waiting,
    refused: refused,
  );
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
