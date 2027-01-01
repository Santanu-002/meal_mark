import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

class HolidayDbService extends DbService {
  const HolidayDbService(super.db);

  Stream<List<HolidayRuleRow>> watch(String ownerId) =>
      _rulesOf(ownerId).watch();

  Future<List<HolidayRuleRow>> getAll(String ownerId) =>
      _rulesOf(ownerId).get();

  SimpleSelectStatement<$HolidayRulesTable, HolidayRuleRow> _rulesOf(
    String ownerId,
  ) => db.select(db.holidayRules)
    ..where((row) => row.ownerId.equals(ownerId))
    ..orderBy([(row) => OrderingTerm.asc(row.rowId)]);

  Future<void> save(HolidayRuleRow rule) => db
      .into(db.holidayRules)
      // A row alone would skip the empty values instead of saving them.
      .insertOnConflictUpdate(rule.toCompanion(false));

  Future<void> remove(String ruleId) =>
      _removeWhere((row) => row.id.equals(ruleId));

  Future<void> removeOfMeal(String mealId) =>
      _removeWhere((row) => row.mealId.equals(mealId));

  Future<void> removeOfVendor(String vendorId) =>
      _removeWhere((row) => row.vendorId.equals(vendorId));

  Future<void> _removeWhere(
    Expression<bool> Function($HolidayRulesTable row) condition,
  ) => (db.delete(db.holidayRules)..where(condition)).go();
}
