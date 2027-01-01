import 'dart:convert';

import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/core/services/database/holiday_db_service.dart';
import 'package:meal_mark/features/meals/data/models/holiday_rule_model.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';

/// Keeps the user's days off on this device.
class HolidayLocalDataSource {
  const HolidayLocalDataSource(this._holidays);

  final HolidayDbService _holidays;

  Stream<List<HolidayRule>> watchRules(String ownerId) =>
      _holidays.watch(ownerId).map(_toRules).distinctLists;

  Future<List<HolidayRule>> getRules(String ownerId) async =>
      _toRules(await _holidays.getAll(ownerId));

  Future<void> saveRule(String ownerId, HolidayRule rule) => _holidays.save(
    HolidayRuleRow(
      id: rule.id,
      ownerId: ownerId,
      mealId: rule.mealId,
      vendorId: rule.vendorId,
      dates: jsonEncode(HolidayDatesModel.fromEntity(rule.dates)),
      minute: rule.minute,
    ),
  );

  Future<void> removeRule(String ruleId) => _holidays.remove(ruleId);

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
