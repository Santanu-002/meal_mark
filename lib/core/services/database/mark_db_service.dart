import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

/// A meal on a date, which has one mark at most.
typedef MarkKey = (String mealId, DateTime date);

/// The marks and their history.
class MarkDbService extends DbService {
  const MarkDbService(super.db);

  static const _dates = DateConverter();

  Stream<List<MealMarkRow>> watchBetween(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => _marksWhere(
    ownerId,
    _isBetween(db.mealMarks.date, from, to),
  ).watch().map(_toMarks);

  Future<List<MealMarkRow>> getBetween(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) async => _toMarks(
    await _marksWhere(ownerId, _isBetween(db.mealMarks.date, from, to)).get(),
  );

  Stream<List<MealMarkRow>> watchWithStatus(String ownerId, String status) =>
      _marksWhere(
        ownerId,
        db.mealMarks.status.equals(status),
      ).watch().map(_toMarks);

  JoinedSelectStatement _marksWhere(
    String ownerId,
    Expression<bool> condition,
  ) =>
      db.select(db.mealMarks).join([
          innerJoin(
            db.meals,
            db.meals.id.equalsExp(db.mealMarks.mealId),
            useColumns: false,
          ),
        ])
        ..where(db.meals.ownerId.equals(ownerId) & condition)
        ..orderBy([OrderingTerm.asc(db.mealMarks.date)]);

  List<MealMarkRow> _toMarks(List<TypedResult> rows) => [
    for (final row in rows) row.readTable(db.mealMarks),
  ];

  Expression<bool> _isBetween(
    Expression<String> date,
    DateTime from,
    DateTime to,
  ) => date.isBetweenValues(_dates.toSql(from), _dates.toSql(to));

  Future<List<MealMarkRow>> getOfMeals(
    Set<String> mealIds, {
    required DateTime from,
    required DateTime to,
  }) =>
      (db.select(db.mealMarks)..where(
            (row) => row.mealId.isIn(mealIds) & _isBetween(row.date, from, to),
          ))
          .get();

  /// The changes of one date, latest first.
  Stream<List<MarkHistoryRow>> watchHistory(String ownerId, DateTime date) {
    // With a join, SQLite would read the whole history.
    final mealIds = db.selectOnly(db.meals)
      ..addColumns([db.meals.id])
      ..where(db.meals.ownerId.equals(ownerId));

    return (db.select(db.markHistory)
          ..where(
            (row) => row.mealId.isInQuery(mealIds) & row.date.equalsValue(date),
          )
          // Changes from other phones may arrive later than they were made.
          ..orderBy([
            (row) => OrderingTerm.desc(row.changedAt),
            (row) => OrderingTerm.desc(row.rowId),
          ]))
        .watch();
  }

  /// Oldest change first.
  Future<List<MarkHistoryRow>> getHistoryOfMeals(
    Set<String> mealIds, {
    required DateTime from,
    required DateTime to,
  }) =>
      (db.select(db.markHistory)
            ..where(
              (row) =>
                  row.mealId.isIn(mealIds) & _isBetween(row.date, from, to),
            )
            ..orderBy([(row) => OrderingTerm.asc(row.changedAt)]))
          .get();

  /// What the app marked, and the server has never had.
  Future<List<MealMarkRow>> getUnsentAutomatic(String ownerId) async {
    final waiting =
        db.select(db.syncRows).join([
          innerJoin(
            db.mealMarks,
            (db.mealMarks.mealId +
                    const Constant(SyncTable.separator) +
                    db.mealMarks.date)
                .equalsExp(db.syncRows.key),
          ),
        ])..where(
          db.syncRows.ownerId.equals(ownerId) &
              db.syncRows.kind.equals(db.mealMarks.actualTableName) &
              db.syncRows.revision.equals(0) &
              db.syncRows.isAutomatic,
        );
    return _toMarks(await waiting.get());
  }

  /// Saves [marks], deletes those in [removed] and adds [history], in one go.
  Future<void> save(
    Iterable<MealMarkRow> marks, {
    required Iterable<MarkHistoryRow> history,
    Iterable<MarkKey> removed = const [],
  }) => db.batch((batch) {
    // Rows alone would skip the empty values instead of saving them.
    batch
      ..insertAllOnConflictUpdate(
        db.mealMarks,
        marks.map((mark) => mark.toCompanion(false)),
      )
      ..insertAllOnConflictUpdate(db.markHistory, history);
    for (final (mealId, date) in removed) {
      batch.deleteWhere(
        db.mealMarks,
        (row) => row.mealId.equals(mealId) & row.date.equalsValue(date),
      );
    }
  });

  /// Leaves the [marks] that the user has changed since.
  Future<void> removeAutomatic(
    Iterable<MarkKey> marks, {
    required Iterable<String> historyIds,
  }) => db.batch((batch) {
    for (final (mealId, date) in marks) {
      batch.deleteWhere(
        db.mealMarks,
        (row) =>
            row.mealId.equals(mealId) &
            row.date.equalsValue(date) &
            row.isAutomatic,
      );
    }
    for (final id in historyIds) {
      batch.deleteWhere(db.markHistory, (row) => row.id.equals(id));
    }
  });

  Future<void> saveReason(String changeId, String? reason, {String? note}) =>
      (db.update(
        db.markHistory,
      )..where((row) => row.id.equals(changeId))).write(
        MarkHistoryCompanion(reason: Value(reason), note: Value(note)),
      );

  /// Takes the vendor off the marks that have this [status].
  Future<void> forgetVendor(String vendorId, {required String status}) =>
      (db.update(db.mealMarks)..where(
            (row) => row.vendorId.equals(vendorId) & row.status.equals(status),
          ))
          .write(const MealMarksCompanion(vendorId: Value(null)));
}
