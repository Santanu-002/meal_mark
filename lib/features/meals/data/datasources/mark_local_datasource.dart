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
  }) {
    final query =
        _db.select(_db.mealMarks).join([
          innerJoin(
            _db.meals,
            _db.meals.id.equalsExp(_db.mealMarks.mealId),
            useColumns: false,
          ),
        ])..where(
          _db.meals.ownerId.equals(ownerId) &
              _db.mealMarks.date.isBetweenValues(
                _dates.toSql(from),
                _dates.toSql(to),
              ),
        );
    return query.watch().map(
      (rows) => [
        for (final row in rows) row.readTable(_db.mealMarks)._toEntity(),
      ],
    );
  }

  Stream<List<MarkChange>> watchHistory(String mealId, DateTime date) =>
      (_db.select(_db.markHistory)
            ..where(
              (row) => row.mealId.equals(mealId) & row.date.equalsValue(date),
            )
            ..orderBy([(row) => OrderingTerm.desc(row.rowId)]))
          .watch()
          .map((rows) => [for (final row in rows) row._toEntity()]);

  Future<void> saveMark(MealMark mark) => _db.transaction(() async {
    final saved =
        await (_db.select(_db.mealMarks)..where(
              (row) =>
                  row.mealId.equals(mark.mealId) &
                  row.date.equalsValue(mark.date),
            ))
            .getSingleOrNull();
    final isCleared = saved == null || saved.status == MarkStatus.cleared.name;
    final isUnchanged = isCleared && mark.status == MarkStatus.cleared;
    if (isUnchanged || saved?._toEntity() == mark) return;

    await _db
        .into(_db.mealMarks)
        .insertOnConflictUpdate(
          MealMarkRow(
            mealId: mark.mealId,
            date: mark.date,
            status: mark.status.name,
            vendorId: mark.vendorId,
            halfPlates: mark.halfPlates,
            // A row alone would skip the empty values instead of saving them.
          ).toCompanion(false),
        );
    await _db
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
          ),
        );
  });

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
    ),
    reason: reason == null ? null : ChangeReason.values.byName(reason!),
    note: note,
  );
}
