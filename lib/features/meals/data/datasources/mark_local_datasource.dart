import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/converters/date_converter.dart';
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
  }) => _marksWhere(ownerId, _isBetween(from, to)).watch().map(_toMarks);

  Future<List<MealMark>> getMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) async => _toMarks(await _marksWhere(ownerId, _isBetween(from, to)).get());

  Stream<List<MealMark>> watchUnconfirmed(String ownerId) => _marksWhere(
    ownerId,
    _db.mealMarks.status.equals(MarkStatus.unconfirmed.name),
  ).watch().map(_toMarks);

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

  Stream<List<MarkChange>> watchHistory(String mealId, DateTime date) =>
      (_db.select(_db.markHistory)
            ..where(
              (row) => row.mealId.equals(mealId) & row.date.equalsValue(date),
            )
            ..orderBy([(row) => OrderingTerm.desc(row.rowId)]))
          .watch()
          .map((rows) => [for (final row in rows) row._toEntity()]);

  Future<T> transaction<T>(Future<T> Function() action) =>
      _db.transaction(action);

  /// Saves the [marks] that are a real change, and adds them to the history.
  Future<void> saveMarks(Iterable<MealMark> marks, {ChangeReason? reason}) =>
      _db.transaction(() async {
        for (final mark in marks) {
          final saved = await _find(mark.mealId, mark.date);
          final isCleared = saved == null || saved.status == MarkStatus.cleared;
          final isUnchanged = isCleared && mark.status == MarkStatus.cleared;
          if (isUnchanged || saved == mark) continue;

          // Unmarked before the meal, it can still be marked automatically.
          // So can one that was only changed in advance.
          final isOpen =
              saved?.status == MarkStatus.planned ||
              mark.isAhead(DateTime.now());
          mark.status == MarkStatus.cleared && isOpen
              ? await _remove(mark)
              : await _write(mark);
          await _addToHistory(mark, reason);
        }
      });

  /// Saves marks made by the app. Never replaces what is already marked.
  Future<void> saveAutomaticMarks(Iterable<MealMark> marks) =>
      _db.transaction(() async {
        for (final mark in marks) {
          final saved = await _find(mark.mealId, mark.date);
          if (saved != null && saved.status != MarkStatus.planned) continue;

          await _write(mark);
          // Not a change yet: the user is still to answer.
          if (mark.status == MarkStatus.unconfirmed) continue;
          await _addToHistory(mark, null);
        }
      });

  Future<MealMark?> _find(String mealId, DateTime date) async {
    final row =
        await (_db.select(_db.mealMarks)..where(
              (row) => row.mealId.equals(mealId) & row.date.equalsValue(date),
            ))
            .getSingleOrNull();
    return row?._toEntity();
  }

  Future<void> _write(MealMark mark) => _db
      .into(_db.mealMarks)
      .insertOnConflictUpdate(
        MealMarkRow(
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
        ).toCompanion(false),
      );

  Future<void> _remove(MealMark mark) =>
      (_db.delete(_db.mealMarks)..where(
            (row) =>
                row.mealId.equals(mark.mealId) &
                row.date.equalsValue(mark.date),
          ))
          .go();

  Future<void> _addToHistory(MealMark mark, ChangeReason? reason) => _db
      .into(_db.markHistory)
      .insert(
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
        ),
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
