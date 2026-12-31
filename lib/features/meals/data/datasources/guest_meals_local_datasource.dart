import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';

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
        await _skipFixedBillsOf(from);
        await move(from: from, to: to);
      });

  /// Bills that started while those meals did not count are not charged.
  Future<void> _skipFixedBillsOf(String ownerId) {
    final today = DateTime.now().dateOnly;
    final vendorIds = _db.selectOnly(_db.vendors)
      ..addColumns([_db.vendors.id])
      ..where(_db.vendors.ownerId.equals(ownerId));
    return (_db.update(_db.paymentTermsTable)..where(
          (row) =>
              row.vendorId.isInQuery(vendorIds) &
              row.fixedPaise.isNotNull() &
              row.fixedFrom.isSmallerThan(Variable(today.isoDate)),
        ))
        .write(PaymentTermsTableCompanion(fixedFrom: Value(today)));
  }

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
