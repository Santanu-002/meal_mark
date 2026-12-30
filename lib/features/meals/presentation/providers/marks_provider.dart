import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

/// The marks of the month that starts on the given date.
final monthMarksProvider = StreamProvider.autoDispose
    .family<List<MealMark>, DateTime>((ref, month) {
      final ownerId = ref.watch(ownerIdProvider);
      if (ownerId == null) return Stream.value(const []);
      return ref
          .watch(markRepositoryProvider)
          .watchMarks(
            ownerId,
            from: month,
            to: DateTime.utc(month.year, month.month, month.daysInMonth),
          );
    });

/// What to show on any date of the month that starts on the given date.
final monthPlanProvider = Provider.autoDispose
    .family<AsyncValue<MealPlan>, DateTime>((ref, month) {
      final today = ref.watch(todayProvider);
      final meals = ref.watch(mealsProvider);
      final marks = ref.watch(monthMarksProvider(month));
      return switch (meals) {
        AsyncValue(hasValue: true, value: final meals!) => marks.whenData(
          (marks) => MealPlan(meals: meals, marks: marks, today: today),
        ),
        // Still loading, or failed.
        _ => meals.whenData(
          (meals) => MealPlan(meals: meals, marks: const [], today: today),
        ),
      };
    });

typedef MealDate = ({String mealId, DateTime date});

/// The history of a meal on a date, newest first.
final markHistoryProvider = StreamProvider.autoDispose
    .family<List<MarkChange>, MealDate>(
      (ref, key) =>
          ref.watch(markRepositoryProvider).watchHistory(key.mealId, key.date),
    );
