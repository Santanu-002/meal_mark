import 'package:dartx/dartx.dart';
import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/auto_marker.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/domain/repositories/mark_repository.dart';

class MarkRepositoryImpl implements MarkRepository {
  const MarkRepositoryImpl(this._local, this._meals, this._holidays);

  final MarkLocalDataSource _local;
  final MealLocalDataSource _meals;
  final HolidayLocalDataSource _holidays;

  @override
  Stream<List<MealMark>> watchMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => _local.watchMarks(ownerId, from: from, to: to);

  @override
  Stream<List<MealMark>> watchUnconfirmed(String ownerId) =>
      _local.watchUnconfirmed(ownerId);

  @override
  Future<Result<List<MealMark>>> getAutomaticMarks(
    String ownerId, {
    required DateTime from,
    required DateTime to,
  }) => runCatching(() async {
    final marks = await _local.getMarks(ownerId, from: from, to: to);
    return [
      for (final mark in marks)
        if (mark.isAutomatic && mark.status == MarkStatus.eaten) mark,
    ];
  });

  @override
  Future<Result<CatchUp>> catchUp(
    String ownerId,
    DateTime now, {
    bool isPlanChanging = false,
  }) => runCatching(
    // Together, so that nothing changes in between.
    () => _local.transaction(() async {
      final meals = await _meals.getMeals(ownerId);
      final from = [
        for (final meal in meals)
          if (!meal.isArchived) ?meal.autoFrom,
      ].min();
      final result = AutoMarker(
        meals: meals,
        marks: from == null
            ? const []
            : await _local.getMarks(
                ownerId,
                from: from.dateOnly,
                to: now.dateOnly,
              ),
        rules: await _holidays.getRules(ownerId),
        now: now,
      ).run(isPlanChanging: isPlanChanging);
      await _local.saveAutomaticMarks(result.marks.keys, madeAt: result.marks);
      await _meals.saveAutoFrom(result.autoFrom);
      return result;
    }),
  );

  @override
  Future<Result<Set<MealMark>>> getUnsentOnDaysOff(String ownerId) =>
      runCatching(
        () => _local.transaction(() async {
          final marks = await _local.getUnsentAutomaticMarks(ownerId);
          if (marks.isEmpty) return const {};

          final plan = MealPlan(
            meals: await _meals.getMeals(ownerId),
            marks: const [],
            rules: await _holidays.getRules(ownerId),
            today: DateTime.now().dateOnly,
          );
          return {
            for (final mark in marks)
              if (plan.find(mark.mealId, mark.date)?.state == DayMealState.off)
                mark,
          };
        }),
      );

  @override
  Future<Result<Unit>> removeAutomaticMarks(Set<MealMark> marks) =>
      runCatchingUnit(() => _local.removeAutomaticMarks(marks));

  @override
  Stream<List<MarkChange>> watchHistory(String ownerId, DateTime date) =>
      _local.watchHistory(ownerId, date);

  @override
  Future<Result<Unit>> saveMarks(
    Iterable<MealMark> marks, {
    ChangeReason? reason,
    String? note,
  }) => runCatchingUnit(
    () => _local.saveMarks(marks, reason: reason, note: note),
  );

  @override
  Future<Result<Unit>> saveReason(
    String changeId,
    ChangeReason? reason, {
    String? note,
  }) => runCatchingUnit(() => _local.saveReason(changeId, reason, note: note));
}
