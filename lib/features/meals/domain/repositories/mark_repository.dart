import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

abstract interface class MarkRepository {
  /// The marks from [from] to [to], both included.
  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  });

  /// Newest first.
  Stream<List<MarkChange>> watchHistory(String mealId, DateTime date);

  /// Saves [mark] and adds it to the history. Does nothing if it is unchanged.
  Future<Result<Unit>> saveMark(MealMark mark);

  Future<Result<Unit>> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  });
}
