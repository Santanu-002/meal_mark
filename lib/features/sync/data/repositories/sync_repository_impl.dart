import 'dart:async';

import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/domain/repositories/sync_repository.dart';
import 'package:meal_mark/features/sync/domain/sync_rules.dart';

class SyncRepositoryImpl implements SyncRepository {
  const SyncRepositoryImpl(
    this._remote,
    this._account,
    this._rows,
    this._marks,
  );

  static const _batchSize = 200;

  /// Longer than any request takes. Each request extends it.
  static const _turn = Duration(minutes: 2);

  final SyncRemoteDataSource _remote;
  final SyncAccountLocalDataSource _account;
  final SyncRowsLocalDataSource _rows;
  final MarkRepository _marks;

  @override
  Stream<SyncStatus?> watchStatus(String ownerId) =>
      _account.watchStatus(ownerId);

  @override
  Stream<List<SyncRun>> watchRuns(String ownerId) =>
      _account.watchRuns(ownerId);

  @override
  Future<Result<Unit>> saveSettings(
    String ownerId, {
    required bool isOn,
    SyncFrequency frequency = SyncFrequency.everyChange,
  }) => runCatchingUnit(
    () => _account.saveSettings(ownerId, isOn: isOn, frequency: frequency),
  );

  @override
  Future<Result<Unit>> sync(
    String ownerId,
    SyncCause cause, {
    required DateTime askedAt,
    required int attempt,
    required Future<void> cancelled,
  }) => runCatchingUnit(() async {
    final status = await _account.getStatus(ownerId);
    if (!shouldSync(status, cause, DateTime.now())) return;
    if (!await _account.reserve(ownerId, _turn)) return;

    final run = _Run(ownerId, cancelled);
    final id = await _account.startRun(
      ownerId,
      cause,
      askedAt: askedAt,
      attempt: attempt,
    );
    try {
      if (cause != SyncCause.change) await _rows.retryRefused(ownerId);
      await _pull(run);
      await _push(run);
      await _account.saveSynced(ownerId);
      await _finish(id, run, isWorthLogging: cause == SyncCause.byHand);
    } on _Stopped {
      await _finish(id, run);
    } catch (error) {
      if (run.isCancelled) return _finish(id, run);
      final failure = AppFailure.fromException(error);
      await _account.finishRun(
        id,
        sent: run.sent,
        received: run.received,
        error: failure.message,
        retryAt: isTemporary(failure)
            ? DateTime.now().add(retryDelay(attempt))
            : null,
      );
      rethrow;
    } finally {
      await _account.release(ownerId);
    }
  });

  /// Opening the app often finds nothing new, which is not worth a line.
  Future<void> _finish(int id, _Run run, {bool isWorthLogging = false}) =>
      isWorthLogging || run.sent + run.received > 0
      ? _account.finishRun(id, sent: run.sent, received: run.received)
      : _account.removeRun(id);

  /// Gets everything first, then saves it in one go.
  Future<void> _pull(_Run run) async {
    final ownerId = run.ownerId;
    final revision = await _rows.getRevision(ownerId);
    final news = <SyncedRowModel>[];
    try {
      var hasMore = true;
      while (hasMore) {
        await _checkMayContinue(run);
        final page = await _remote.pull(
          news.lastOrNull?.revision ?? revision,
          cancelled: run.cancelled,
        );
        news.addAll(page.rows);
        hasMore = page.hasMore;
      }
    } on NotFoundException {
      // The first sync of this account, or its copy is gone.
      await _remote.start(cancelled: run.cancelled);
      await _rows.restart(ownerId);
      return;
    }
    if (news.isEmpty) return;

    run.received = await _rows.save(
      ownerId,
      news,
      revision: news.last.revision,
    );
    // Another phone may have had a day off that was marked here meanwhile.
    final dropped = await _marks.removeUnsentOnDaysOff(ownerId);
    dropped.getOrElse((failure) => throw failure);
  }

  Future<void> _push(_Run run) async {
    while (true) {
      final changes = await _rows.nextChanges(run.ownerId, _batchSize);
      if (changes.isEmpty) return;

      await _checkMayContinue(run);
      try {
        final rows = await _remote.push(changes, cancelled: run.cancelled);
        await _rows.save(run.ownerId, rows, sent: changes);
        run.sent += changes.length;
      } on ValidationException catch (error) {
        await _setAside(changes, error);
      }
    }
  }

  /// Sets aside the changes that [error] is about, so that the others go on.
  Future<void> _setAside(
    List<SyncChangeModel> changes,
    ValidationException error,
  ) async {
    final refused = {
      for (final MapEntry(key: field, value: message) in error.fields.entries)
        if (_changeIndex.firstMatch(field)?.group(1) case final index?)
          int.parse(index): message,
    };
    if (refused.isEmpty) throw error;
    for (final MapEntry(key: index, value: message) in refused.entries) {
      await _rows.saveRefused(changes[index], message);
    }
  }

  static final _changeIndex = RegExp(r'\bchanges\.(\d+)');

  /// The user may have signed out or turned sync off since the last request.
  Future<void> _checkMayContinue(_Run run) async {
    final status = await _account.getStatus(run.ownerId);
    if (run.isCancelled || !(status?.isOn ?? false)) throw const _Stopped();
    await _account.extend(run.ownerId, _turn);
  }
}

/// How far a sync has come.
class _Run {
  _Run(this.ownerId, this.cancelled) {
    cancelled.then((_) => isCancelled = true).ignore();
  }

  final String ownerId;
  final Future<void> cancelled;
  bool isCancelled = false;
  int sent = 0;
  int received = 0;
}

/// Ends a sync that is no longer wanted.
class _Stopped implements Exception {
  const _Stopped();
}
