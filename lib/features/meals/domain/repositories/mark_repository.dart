import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/auto_marker.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

abstract interface class MarkRepository {
  /// The marks from [from] to [to], both included.
  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  });

  /// The marks the user is still to confirm, oldest first.
  Stream<List<MealMark>> watchUnconfirmed(String ownerId);

  /// Meals marked by the app as eaten from [from] to [to], both included.
  Future<Result<List<MealMark>>> getAutomaticMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  });

  /// Marks what is due by [now], if automatic. Call it with [isPlanChanging]
  /// before a change to the meals or days off.
  Future<Result<CatchUp>> catchUp(
    String ownerId,
    DateTime now, {
    bool isPlanChanging = false,
  });

  /// The automatic marks that no other phone has seen, on days that are off.
  Future<Result<Set<MealMark>>> getUnsentOnDaysOff(String ownerId);

  /// Removes [marks] made by the app, unless the user has changed them since.
  Future<Result<Unit>> removeAutomaticMarks(Set<MealMark> marks);

  /// The changes to every meal on [date], newest first.
  Stream<List<MarkChange>> watchHistory(String ownerId, DateTime date);

  /// Saves [marks] and adds them to the history, with a [reason] if there is
  /// one, and a [note] for [ChangeReason.other]. Skips those that are unchanged.
  Future<Result<Unit>> saveMarks(
    Iterable<MealMark> marks, {
    ChangeReason? reason,
    String? note,
  });

  Future<Result<Unit>> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  });
}
