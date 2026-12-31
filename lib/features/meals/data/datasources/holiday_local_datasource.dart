import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/data/models/holiday_rule_model.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';

/// Keeps the user's days off on this device.
class HolidayLocalDataSource {
  const HolidayLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<HolidayRule>> watchRules(String ownerId) =>
      _rulesOf(ownerId).watch().map(_toRules).distinctLists;

  Future<List<HolidayRule>> getRules(String ownerId) async =>
      _toRules(await _rulesOf(ownerId).get());

  Future<void> saveRule(String ownerId, HolidayRule rule) => _db
      .into(_db.holidayRules)
      .insertOnConflictUpdate(
        HolidayRuleRow(
          id: rule.id,
          ownerId: ownerId,
          mealId: rule.mealId,
          vendorId: rule.vendorId,
          dates: jsonEncode(HolidayDatesModel.fromEntity(rule.dates)),
          minute: rule.minute,
          // A row alone would skip the empty values instead of saving them.
        ).toCompanion(false),
      );

  Future<void> removeRule(String ruleId) => (_db.delete(
    _db.holidayRules,
  )..where((row) => row.id.equals(ruleId))).go();

  SimpleSelectStatement<$HolidayRulesTable, HolidayRuleRow> _rulesOf(
    String ownerId,
  ) => _db.select(_db.holidayRules)
    ..where((row) => row.ownerId.equals(ownerId))
    ..orderBy([(row) => OrderingTerm.asc(row.rowId)]);

  static List<HolidayRule> _toRules(List<HolidayRuleRow> rows) => [
    for (final row in rows)
      HolidayRule(
        id: row.id,
        dates: HolidayDatesModel.fromJson(jsonDecode(row.dates) as Json)
            .toEntity(),
        mealId: row.mealId,
        vendorId: row.vendorId,
        minute: row.minute,
      ),
  ];
}
