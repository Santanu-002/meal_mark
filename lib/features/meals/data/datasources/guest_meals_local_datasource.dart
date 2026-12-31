import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';

/// Changes who owns the meals, vendors and days off on this device. Their marks and
/// history go with them.
class GuestMealsLocalDataSource {
  const GuestMealsLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<bool> watchHasMeals(String ownerId) =>
      _activeMeals(ownerId).watch().map((meals) => meals.isNotEmpty);

  Future<bool> hasMeals(String ownerId) async =>
      (await _activeMeals(ownerId).get()).isNotEmpty;

  Future<void> move({required String from, required String to}) =>
      _db.transaction(() async {
        await _updateMeals(from, MealsCompanion(ownerId: Value(to)));
        await _updateVendors(from, VendorsCompanion(ownerId: Value(to)));
        await (_db.update(_db.holidayRules)
              ..where((row) => row.ownerId.equals(from)))
            .write(HolidayRulesCompanion(ownerId: Value(to)));
      });

  /// Archives everything [to] has first.
  Future<void> replace({required String from, required String to}) =>
      _db.transaction(() async {
        await archive(to);
        // Until now, the meals of [to] were the ones that counted.
        await (_db.update(_db.meals)..where(
              (row) => row.ownerId.equals(from) & row.autoFrom.isNotNull(),
            ))
            .write(MealsCompanion(autoFrom: Value(DateTime.now())));
        await move(from: from, to: to);
      });

  Future<void> archive(String ownerId) => _db.transaction(() async {
    await _updateMeals(ownerId, const MealsCompanion(isArchived: Value(true)));
    await _updateVendors(
      ownerId,
      const VendorsCompanion(isArchived: Value(true)),
    );
    await (_db.delete(
      _db.holidayRules,
    )..where((row) => row.ownerId.equals(ownerId))).go();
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
