import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_queue.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';

/// Changes who owns the meals, vendors and days off on this device. Their marks and
/// history go with them.
class GuestMealsLocalDataSource {
  const GuestMealsLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<bool> watchHasMeals(String ownerId) =>
      _activeMeals(ownerId).watch().map((meals) => meals.isNotEmpty);

  Future<Set<String>> getMealIds(String ownerId) async => {
    for (final meal in await _activeMeals(ownerId).get()) meal.id,
  };

  Future<void> move({required String from, required String to}) =>
      _db.transaction(() async {
        await _updateMeals(from, MealsCompanion(ownerId: Value(to)));
        await _updateVendors(from, VendorsCompanion(ownerId: Value(to)));
        await (_db.update(_db.holidayRules)
              ..where((row) => row.ownerId.equals(from)))
            .write(HolidayRulesCompanion(ownerId: Value(to)));
        // Their marks, prices and so on do not name the owner.
        await _db.queueAgain(to);
      });

  /// Deletes everything [to] has first.
  Future<void> replace({required String from, required String to}) =>
      _db.transaction(() async {
        await delete(to);
        await move(from: from, to: to);
      });

  /// Deletes everything [ownerId] has, with its marks, history and payments. If
  /// they sync, the server and their other phones delete it too.
  Future<void> delete(String ownerId) => _db.transaction(() async {
    // What refers to a row goes before it.
    for (final table in _db.syncTables.reversed) {
      await _db.customUpdate(
        'DELETE FROM ${table.kind} AS t WHERE ${table.owner.sqlFor('t')} = ?',
        variables: [Variable(ownerId)],
        updates: {table.table},
        updateKind: UpdateKind.delete,
      );
    }
  });

  SimpleSelectStatement<$MealsTable, MealRow> _activeMeals(String ownerId) =>
      _db.select(_db.meals)..where(
        (row) => row.ownerId.equals(ownerId) & row.isArchived.equals(false),
      );

  Future<void> _updateMeals(String ownerId, MealsCompanion change) =>
      (_db.update(
        _db.meals,
      )..where((row) => row.ownerId.equals(ownerId))).write(change);

  Future<void> _updateVendors(String ownerId, VendorsCompanion change) =>
      (_db.update(
        _db.vendors,
      )..where((row) => row.ownerId.equals(ownerId))).write(change);
}
