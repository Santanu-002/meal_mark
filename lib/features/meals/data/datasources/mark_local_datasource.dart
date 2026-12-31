import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

/// Keeps marks and their history on this device.
class MarkLocalDataSource {
  const MarkLocalDataSource(this._db);

  static const _dates = DateConverter();

  final AppDatabase _db;

  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => _marksWhere(
    ownerId,
    _isBetween(from, to),
  ).watch().map(_toMarks).distinctLists;

  Future<List<MealMark>> getMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) async => _toMarks(await _marksWhere(ownerId, _isBetween(from, to)).get());

  Stream<List<MealMark>> watchUnconfirmed(String ownerId) => _marksWhere(
    ownerId,
    _db.mealMarks.status.equals(MarkStatus.unconfirmed.name),
  ).watch().map(_toMarks).distinctLists;

  JoinedSelectStatement _marksWhere(
    String ownerId,
    Expression<bool> condition,
  ) =>
      _db.select(_db.mealMarks).join([
          innerJoin(
            _db.meals,
            _db.meals.id.equalsExp(_db.mealMarks.mealId),
            useColumns: false,
          ),
        ])
        ..where(_db.meals.ownerId.equals(ownerId) & condition)
        ..orderBy([OrderingTerm.asc(_db.mealMarks.date)]);

  Expression<bool> _isBetween(DateTime from, DateTime to) =>
      _db.mealMarks.date.isBetweenValues(_dates.toSql(from), _dates.toSql(to));

  List<MealMark> _toMarks(List<TypedResult> rows) => [
    for (final row in rows) row.readTable(_db.mealMarks)._toEntity(),
  ];

  Stream<List<MarkChange>> watchHistory(String ownerId, DateTime date) {
    // With a join, SQLite would read the whole history.
    final mealIds = _db.selectOnly(_db.meals)
      ..addColumns([_db.meals.id])
      ..where(_db.meals.ownerId.equals(ownerId));

    return (_db.select(_db.markHistory)
          ..where(
            (row) => row.mealId.isInQuery(mealIds) & row.date.equalsValue(date),
          )
          ..orderBy([(row) => OrderingTerm.desc(row.rowId)]))
        .watch()
        .map((rows) => [for (final row in rows) row._toEntity()])
        .distinctLists;
  }

  Future<T> transaction<T>(Future<T> Function() action) =>
      _db.transaction(action);

  /// Saves the [marks] that are a real change, and adds them to the history.
  Future<void> saveMarks(Iterable<MealMark> marks, {ChangeReason? reason}) =>
      _db.transaction(() async {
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
              saved?.status == MarkStatus.planned ||
              mark.isAhead(DateTime.now());
          final isRemoved = mark.status == MarkStatus.cleared && isOpen;
          (isRemoved ? removed : written).add(mark);
        }
        await _write(
          written,
          removed: removed,
          history: [...written, ...removed],
          reason: reason,
        );
      });

  /// Saves marks made by the app. Never replaces what is already marked.
  Future<void> saveAutomaticMarks(
    Iterable<MealMark> marks,
  ) => _db.transaction(() async {
    final savedMarks = await _savedFor(marks);
    final written = [
      for (final mark in marks)
        if (savedMarks[mark.key]?.status case null || MarkStatus.planned) mark,
    ];
    await _write(
      written,
      // Not a change yet: the user is still to answer.
      history: written.where((mark) => mark.status != MarkStatus.unconfirmed),
    );
  });

  /// What is saved now for the meals and dates of [marks], read at once.
  Future<Map<MarkKey, MealMark>> _savedFor(Iterable<MealMark> marks) async {
    if (marks.isEmpty) return const {};

    final dates = marks.map((mark) => mark.date);
    final rows =
        await (_db.select(_db.mealMarks)..where(
              (row) =>
                  row.mealId.isIn({for (final mark in marks) mark.mealId}) &
                  _isBetween(dates.min()!, dates.max()!),
            ))
            .get();
    return rows.map((row) => row._toEntity()).associateBy((mark) => mark.key);
  }

  /// Saves [marks], deletes those in [removed] and adds [history], in one go.
  Future<void> _write(
    Iterable<MealMark> marks, {
    required Iterable<MealMark> history,
    Iterable<MealMark> removed = const [],
    ChangeReason? reason,
  }) => _db.batch((batch) {
    batch
      ..insertAllOnConflictUpdate(_db.mealMarks, marks.map(_toRow))
      ..insertAll(
        _db.markHistory,
        history.map((mark) => _toHistoryRow(mark, reason)),
      );
    for (final mark in removed) {
      batch.deleteWhere(
        _db.mealMarks,
        (row) =>
            row.mealId.equals(mark.mealId) & row.date.equalsValue(mark.date),
      );
    }
  });

  static MealMarksCompanion _toRow(MealMark mark) => MealMarkRow(
    mealId: mark.mealId,
    date: mark.date,
    status: mark.status.name,
    vendorId: mark.vendorId,
    halfPlates: mark.halfPlates,
    minute: mark.minute,
    isAutomatic: mark.isAutomatic,
    pricePaise: mark.pricePaise,
    isCharged: mark.isCharged,
    // A row alone would skip the empty values instead of saving them.
  ).toCompanion(false);

  static MarkHistoryRow _toHistoryRow(MealMark mark, ChangeReason? reason) =>
      MarkHistoryRow(
        id: const Uuid().v4(),
        mealId: mark.mealId,
        date: mark.date,
        changedAt: DateTime.now(),
        status: mark.status.name,
        vendorId: mark.vendorId,
        halfPlates: mark.halfPlates,
        minute: mark.minute,
        isAutomatic: mark.isAutomatic,
        pricePaise: mark.pricePaise,
        isCharged: mark.isCharged,
        reason: reason?.name,
      );

  Future<void> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => (_db.update(_db.markHistory)..where((row) => row.id.equals(changeId)))
      .write(
        MarkHistoryCompanion(reason: Value(reason?.name), note: Value(note)),
      );
}

/// A meal on a date, which has one mark at most.
typedef MarkKey = (String mealId, DateTime date);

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
