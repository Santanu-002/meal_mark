import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

typedef MealWithDays = ({MealRow meal, List<MealDayRow> days});

class MealDbService extends DbService {
  const MealDbService(super.db);

  Stream<List<MealWithDays>> watch(String ownerId) =>
      _mealsOf(ownerId).watch().map(_group);

  Future<List<MealWithDays>> getAll(String ownerId) async =>
      _group(await _mealsOf(ownerId).get());

  JoinedSelectStatement _mealsOf(String ownerId) =>
      db.select(db.meals).join([
          innerJoin(db.mealDays, db.mealDays.mealId.equalsExp(db.meals.id)),
        ])
        ..where(db.meals.ownerId.equals(ownerId))
        ..orderBy([
          OrderingTerm.asc(db.meals.position),
          OrderingTerm.asc(db.meals.rowId),
          OrderingTerm.asc(db.mealDays.weekday),
        ]);

  List<MealWithDays> _group(List<TypedResult> rows) => [
    for (final MapEntry(key: meal, value: rows)
        in rows.groupBy((row) => row.readTable(db.meals)).entries)
      (meal: meal, days: [for (final row in rows) row.readTable(db.mealDays)]),
  ];

  Stream<List<MealRow>> watchActive(String ownerId) =>
      _activeOf(ownerId).watch();

  Future<List<MealRow>> getActive(String ownerId) => _activeOf(ownerId).get();

  SimpleSelectStatement<$MealsTable, MealRow> _activeOf(String ownerId) =>
      db.select(db.meals)..where(
        (row) => row.ownerId.equals(ownerId) & row.isArchived.equals(false),
      );

  Future<MealRow?> find(String mealId) => (db.select(
    db.meals,
  )..where((row) => row.id.equals(mealId))).getSingleOrNull();

  /// Null if there are no meals.
  Future<int?> getLastPosition(String ownerId) {
    final last = db.meals.position.max();
    final query = db.selectOnly(db.meals)
      ..addColumns([last])
      ..where(db.meals.ownerId.equals(ownerId));
    return query.map((row) => row.read(last)).getSingle();
  }

  Future<void> save(MealRow meal, List<MealDayRow> days) =>
      db.transaction(() async {
        await db
            .into(db.meals)
            // A row alone would skip the empty values instead of saving them.
            .insertOnConflictUpdate(meal.toCompanion(false));
        await db.batch(
          (batch) => batch.insertAllOnConflictUpdate(db.mealDays, [
            for (final day in days) day.toCompanion(false),
          ]),
        );
      });

  Future<void> reorder(List<String> mealIds) => db.transaction(() async {
    for (final (position, id) in mealIds.indexed) {
      await _update(id, MealsCompanion(position: Value(position)));
    }
  });

  /// Skips the meals that have none now.
  Future<void> saveAutoFrom(Map<String, DateTime> autoFrom) =>
      db.transaction(() async {
        for (final MapEntry(key: mealId, value: from) in autoFrom.entries) {
          await (db.update(db.meals)..where(
                (row) => row.id.equals(mealId) & row.autoFrom.isNotNull(),
              ))
              .write(MealsCompanion(autoFrom: Value(from)));
        }
      });

  Future<void> archive(String mealId) =>
      _update(mealId, const MealsCompanion(isArchived: Value(true)));

  Future<void> _update(String mealId, MealsCompanion change) => (db.update(
    db.meals,
  )..where((row) => row.id.equals(mealId))).write(change);
}
