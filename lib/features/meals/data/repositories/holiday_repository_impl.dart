import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/repositories/holiday_repository.dart';

class HolidayRepositoryImpl implements HolidayRepository {
  const HolidayRepositoryImpl(this._local);

  final HolidayLocalDataSource _local;

  @override
  Stream<List<HolidayRule>> watchRules(String ownerId) =>
      _local.watchRules(ownerId);

  @override
  Future<Result<Unit>> saveRule(String ownerId, HolidayRule rule) =>
      runCatchingUnit(() => _local.saveRule(ownerId, rule));

  @override
  Future<Result<Unit>> removeRule(String ruleId) =>
      runCatchingUnit(() => _local.removeRule(ruleId));
}
