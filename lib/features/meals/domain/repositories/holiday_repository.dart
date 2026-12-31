import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';

abstract interface class HolidayRepository {
  /// Oldest first.
  Stream<List<HolidayRule>> watchRules(String ownerId);

  Future<Result<Unit>> saveRule(String ownerId, HolidayRule rule);

  Future<Result<Unit>> removeRule(String ruleId);
}
