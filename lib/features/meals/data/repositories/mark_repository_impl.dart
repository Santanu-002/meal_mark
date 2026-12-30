import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';

class MarkRepositoryImpl implements MarkRepository {
  const MarkRepositoryImpl(this._local);

  final MarkLocalDataSource _local;

  @override
  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => _local.watchMarks(ownerId, from: from, to: to);

  @override
  Stream<List<MarkChange>> watchHistory(String mealId, DateTime date) =>
      _local.watchHistory(mealId, date);

  @override
  Future<Result<Unit>> saveMark(MealMark mark) =>
      runCatchingUnit(() => _local.saveMark(mark));

  @override
  Future<Result<Unit>> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => runCatchingUnit(() => _local.saveReason(changeId, reason, note: note));
}
