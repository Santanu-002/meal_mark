import 'package:dartx/dartx.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/database/mark_db_service.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

/// Keeps marks and their history on this device.
class MarkLocalDataSource {
  const MarkLocalDataSource(this._marks);

  final MarkDbService _marks;

  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => _marks
      .watchBetween(ownerId, from: from, to: to)
      .map(_toMarks)
      .distinctLists;

  Future<List<MealMark>> getMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) async => _toMarks(await _marks.getBetween(ownerId, from: from, to: to));

  Stream<List<MealMark>> watchUnconfirmed(String ownerId) => _marks
      .watchWithStatus(ownerId, MarkStatus.unconfirmed.name)
      .map(_toMarks)
      .distinctLists;

  static List<MealMark> _toMarks(List<MealMarkRow> rows) => [
    for (final row in rows) row._toEntity(),
  ];

  Stream<List<MarkChange>> watchHistory(String ownerId, DateTime date) => _marks
      .watchHistory(ownerId, date)
      .map((rows) => [for (final row in rows) row._toEntity()])
      .distinctLists;

  Future<T> transaction<T>(Future<T> Function() action) =>
      _marks.transaction(action);

  /// Saves the [marks] that are a real change, and adds them to the history.
  Future<void> saveMarks(
    Iterable<MealMark> marks, {
    ChangeReason? reason,
    String? note,
  }) => _marks.transaction(() async {
    final savedMarks = await _savedFor(marks);
    final written = <MealMark>[];
    final removed = <MealMark>[];
    for (final mark in marks) {
      final saved = savedMarks[mark.key];
      final isCleared = saved == null || saved.status == MarkStatus.cleared;
      final isUnchanged = isCleared && mark.status == MarkStatus.cleared;
      if (isUnchanged || saved == mark) continue;

      // Unmarked before the meal, it can still be marked automatically.
      // So can one that was only changed in advance.
      final isOpen =
          saved?.status == MarkStatus.planned || mark.isAhead(DateTime.now());
      final isRemoved = mark.status == MarkStatus.cleared && isOpen;
      (isRemoved ? removed : written).add(mark);
    }
    await _write(
      written,
      removed: removed,
      history: [...written, ...removed],
      reason: reason,
      note: note,
    );
  });

  /// Saves marks made by the app, just now unless [madeAt] says when. Never
  /// replaces what is already marked.
  Future<void> saveAutomaticMarks(
    Iterable<MealMark> marks, {
    Map<MealMark, DateTime> madeAt = const {},
  }) => _marks.transaction(() async {
    final savedMarks = await _savedFor(marks);
    final written = [
      for (final mark in marks)
        if (savedMarks[mark.key]?.status case null || MarkStatus.planned) mark,
    ];
    // Not a change yet: the user is still to answer.
    final history = written.where(
      (mark) => mark.status != MarkStatus.unconfirmed,
    );
    await _write(
      written,
      history: history,
      changedAt: await _notBeforeLastChange(history, madeAt),
      changeId: _automaticChangeId,
    );
  });

  Future<List<MealMark>> getUnsentAutomaticMarks(String ownerId) async =>
      _toMarks(await _marks.getUnsentAutomatic(ownerId));

  /// Removes [marks] made by the app, with their history.
  Future<void> removeAutomaticMarks(Iterable<MealMark> marks) =>
      _marks.removeAutomatic(
        marks.map((mark) => mark.key),
        historyIds: marks.map(_automaticChangeId),
      );

  /// The same on every phone, so that a meal they all mark is one change.
  static String _automaticChangeId(MealMark mark) => const Uuid().v5(
    Namespace.url.value,
    '${mark.mealId}/${mark.date.isoDate}',
  );

  /// A meal that was moved to an earlier time was due before that change.
  Future<Map<MealMark, DateTime>> _notBeforeLastChange(
    Iterable<MealMark> marks,
    Map<MealMark, DateTime> madeAt,
  ) async {
    if (marks.isEmpty || madeAt.isEmpty) return const {};

    final dates = marks.map((mark) => mark.date);
    final rows = await _marks.getHistoryOfMeals(
      {for (final mark in marks) mark.mealId},
      from: dates.min()!,
      to: dates.max()!,
    );
    final lastChanges = {
      for (final row in rows) (row.mealId, row.date): row.changedAt,
    };
    return {
      for (final mark in marks)
        if (madeAt[mark] case final madeAt?)
          mark: madeAt.orLater(lastChanges[mark.key] ?? madeAt),
    };
  }

  /// What is saved now for the meals and dates of [marks], read at once.
  Future<Map<MarkKey, MealMark>> _savedFor(Iterable<MealMark> marks) async {
    if (marks.isEmpty) return const {};

    final dates = marks.map((mark) => mark.date);
    final rows = await _marks.getOfMeals(
      {for (final mark in marks) mark.mealId},
      from: dates.min()!,
      to: dates.max()!,
    );
    return rows.map((row) => row._toEntity()).associateBy((mark) => mark.key);
  }

  /// Saves [marks], deletes those in [removed] and adds [history], in one go.
  Future<void> _write(
    Iterable<MealMark> marks, {
    required Iterable<MealMark> history,
    Iterable<MealMark> removed = const [],
    Map<MealMark, DateTime> changedAt = const {},
    String Function(MealMark mark)? changeId,
    ChangeReason? reason,
    String? note,
  }) => _marks.save(
    marks.map(_toRow),
    removed: removed.map((mark) => mark.key),
    history: history.map(
      (mark) => _toHistoryRow(
        mark,
        id: changeId?.call(mark) ?? const Uuid().v4(),
        changedAt: changedAt[mark] ?? DateTime.now(),
        reason: reason,
        note: note,
      ),
    ),
  );

  static MealMarkRow _toRow(MealMark mark) => MealMarkRow(
    mealId: mark.mealId,
    date: mark.date,
    status: mark.status.name,
    vendorId: mark.vendorId,
    halfPlates: mark.halfPlates,
    minute: mark.minute,
    isAutomatic: mark.isAutomatic,
    pricePaise: mark.pricePaise,
    isCharged: mark.isCharged,
  );

  static MarkHistoryRow _toHistoryRow(
    MealMark mark, {
    required String id,
    required DateTime changedAt,
    required ChangeReason? reason,
    required String? note,
  }) => MarkHistoryRow(
    id: id,
    mealId: mark.mealId,
    date: mark.date,
    changedAt: changedAt,
    status: mark.status.name,
    vendorId: mark.vendorId,
    halfPlates: mark.halfPlates,
    minute: mark.minute,
    isAutomatic: mark.isAutomatic,
    pricePaise: mark.pricePaise,
    isCharged: mark.isCharged,
    reason: reason?.name,
    note: note,
  );

  Future<void> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => _marks.saveReason(changeId, reason?.name, note: note);
}

extension on MealMark {
  MarkKey get key => (mealId, date);
}

extension on MealMarkRow {
  MealMark _toEntity() => MealMark(
    mealId: mealId,
    date: date,
    status: MarkStatus.values.byName(status),
    halfPlates: halfPlates,
    vendorId: vendorId,
    minute: minute,
    isAutomatic: isAutomatic,
    pricePaise: pricePaise,
    isCharged: isCharged,
  );
}

extension on MarkHistoryRow {
  MarkChange _toEntity() => MarkChange(
    id: id,
    changedAt: changedAt,
    mark: MealMark(
      mealId: mealId,
      date: date,
      status: MarkStatus.values.byName(status),
      halfPlates: halfPlates,
      vendorId: vendorId,
      minute: minute,
      isAutomatic: isAutomatic,
      pricePaise: pricePaise,
      isCharged: isCharged,
    ),
    reason: reason == null ? null : ChangeReason.values.byName(reason!),
    note: note,
  );
}
