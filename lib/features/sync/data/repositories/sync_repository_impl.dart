import 'dart:async';
import 'dart:math';

import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/core/error/app_failure.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/meals/domain/repositories/guest_meals_repository.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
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
    this._meals,
  );

  static const _batchSize = 200;

  /// Longer than any request takes. Each request extends it.
  static const _turn = Duration(minutes: 2);

  /// How often to look whether the other one is done.
  static const _turnCheck = Duration(seconds: 1);

  final SyncRemoteDataSource _remote;
  final SyncAccountLocalDataSource _account;
  final SyncRowsLocalDataSource _rows;
  final MarkRepository _marks;
  final GuestMealsRepository _meals;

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
  Future<Result<bool>> openAccount(
    String ownerId, {
    required Future<void> cancelled,
    void Function(double progress)? onProgress,
    void Function(AccountOpeningStep step)? onStep,
  }) => runCatching(() async {
    var isRestored = false;
    onStep?.call(AccountOpeningStep.checking);
    if (_account.lastOpened != ownerId && (await _mealIdsOf(ownerId)).isEmpty) {
      final rows =
          await _pullAll(
            ownerId,
            0,
            cancelled: cancelled,
            onProgress: (progress) {
              onStep?.call(AccountOpeningStep.downloading);
              onProgress?.call(progress);
            },
          ) ??
          const [];
      // A guest who has them signed out of this account. The next sync adds
      // what changed on either side since.
      final isHere = await _meals.hasAny({for (final row in rows) row.key});
      isRestored = _rows.mealIdsIn(rows).isNotEmpty && !isHere.orThrow;
      if (isRestored) {
        onStep?.call(AccountOpeningStep.saving);
        await _account.transaction(() async {
          // From before the meals of this account left the phone.
          await _rows.forgetAll(ownerId);
          await _start(ownerId, rows);
        });
        onStep?.call(AccountOpeningStep.finishing);
      }
    }
    (await _meals.moveToEmptyAccount(ownerId)).orThrow;
    await _account.saveOpened(ownerId);
    return isRestored;
  });

  @override
  Future<Result<bool>> openGuest() => runCatching(() async {
    final ownerId = _account.lastOpened;
    if (ownerId == null ||
        (await _mealIdsOf(ownerId)).isEmpty ||
        (await _mealIdsOf(Guest.id)).isNotEmpty) {
      return false;
    }
    (await _meals.moveToGuest(ownerId)).orThrow;
    return true;
  });

  @override
  Future<Result<bool>> turnOn(
    String ownerId, {
    required Future<void> cancelled,
    MealsToKeep? keep,
  }) => runCatching(() async {
    final status = await _account.getStatus(ownerId);
    if (status?.syncedAt != null) {
      // It goes on where it stopped.
      await _account.saveSettings(
        ownerId,
        isOn: true,
        frequency: status!.frequency,
      );
      return true;
    }

    final rows = await _pullAll(ownerId, 0, cancelled: cancelled) ?? const [];
    final own = await _mealIdsOf(ownerId);
    // An earlier try may have sent some of its own already.
    final others = _rows.mealIdsIn(rows).difference(own);
    final haveBoth = own.isNotEmpty && others.isNotEmpty;
    if (haveBoth && keep == null) return false;

    await _account.transaction(() async {
      if (haveBoth && keep == MealsToKeep.account) {
        (await _meals.delete(ownerId)).orThrow;
        await _rows.forgetUnknown(ownerId, rows);
      }
      await _start(
        ownerId,
        rows,
        isReplaced: haveBoth && keep == MealsToKeep.device,
      );
    });
    return true;
  });

  /// Turns sync on with the [rows] of the account, or in place of them.
  Future<void> _start(
    String ownerId,
    List<SyncedRowModel> rows, {
    bool isReplaced = false,
  }) => _account.transaction(() async {
    await _account.saveSettings(
      ownerId,
      isOn: true,
      frequency: SyncFrequency.everyChange,
    );
    if (rows.isEmpty) return;
    final revision = rows.last.revision;
    await (isReplaced
        ? _rows.replace(ownerId, rows, revision: revision)
        : _rows.save(ownerId, rows, revision: revision));
    await _account.saveSynced(ownerId);
  });

  Future<Set<String>> _mealIdsOf(String ownerId) async =>
      (await _meals.getMealIds(ownerId)).orThrow;

  @override
  Future<Result<Unit>> sync(
    String ownerId,
    SyncCause cause, {
    required DateTime askedAt,
    required int attempt,
    required Future<void> cancelled,
  }) => runCatchingUnit(() async {
    final status = await _account.getStatus(ownerId);
    final isDue = shouldSync(status, cause, DateTime.now());
    final run = _Run(ownerId, cancelled);
    if (isDue) await _waitForTurn(run);
    // The phone's job may have saved something since the last sync.
    _rows.reload();
    if (!isDue || run.isCancelled) return;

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

  /// The app may have been opened while the phone's job is syncing, which has its
  /// own connection to the database.
  Future<void> _waitForTurn(_Run run) async {
    while (!run.isCancelled && !await _account.reserve(run.ownerId, _turn)) {
      await Future<void>.delayed(_turnCheck);
    }
  }

  /// Opening the app often finds nothing new, which is not worth a line.
  Future<void> _finish(int id, _Run run, {bool isWorthLogging = false}) =>
      isWorthLogging || run.sent + run.received > 0
      ? _account.finishRun(id, sent: run.sent, received: run.received)
      : _account.removeRun(id);

  /// Gets everything first, then saves it in one go.
  Future<void> _pull(_Run run) async {
    final ownerId = run.ownerId;
    final revision = await _rows.getRevision(ownerId);
    final news = await _pullAll(
      ownerId,
      revision,
      cancelled: run.cancelled,
      beforeEach: () => _checkMayContinue(run),
    );
    if (news == null) {
      // The first sync of this account, or its copy is gone.
      await _remote.start(cancelled: run.cancelled);
      await _rows.restart(ownerId);
      return;
    }
    if (news.isEmpty) return;

    // Those were marked before this phone had them off, so they stay.
    final offHere = (await _marks.getUnsentOnDaysOff(ownerId)).orThrow;
    run.received = await _rows.save(
      ownerId,
      news,
      revision: news.last.revision,
    );
    // Another phone may have had a day off that was marked here meanwhile.
    final off = (await _marks.getUnsentOnDaysOff(ownerId)).orThrow;
    (await _marks.removeAutomaticMarks(off.difference(offHere))).orThrow;
  }

  /// Everything that changed after [revision], or null if the account has no
  /// copy on the server.
  Future<List<SyncedRowModel>?> _pullAll(
    String ownerId,
    int revision, {
    required Future<void> cancelled,
    Future<void> Function()? beforeEach,
    void Function(double progress)? onProgress,
  }) async {
    final rows = <SyncedRowModel>[];
    try {
      var hasMore = true;
      while (hasMore) {
        await beforeEach?.call();
        final page = await _remote.pull(
          rows.lastOrNull?.revision ?? revision,
          cancelled: cancelled,
        );
        rows.addAll(page.rows);
        hasMore = page.hasMore;
        if (rows.isNotEmpty) {
          onProgress?.call(min(1, rows.last.revision / page.revision));
        }
      }
      return rows;
    } on NotFoundException {
      return null;
    }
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
