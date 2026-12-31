import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/holidays_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_di_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_provider.dart';
import 'package:meal_mark/features/meals/presentation/providers/today_provider.dart';

final marksProvider = StreamProvider.autoDispose
    .family<List<MealMark>, DateRange>((ref, range) {
      final ownerId = ref.watch(ownerIdProvider);
      return ownerId == null
          ? Stream.value(const [])
          : ref
                .watch(markRepositoryProvider)
                .watchMarks(ownerId, from: range.from, to: range.to);
    });

/// What to show on any date of a range.
final mealPlanProvider = Provider.autoDispose
    .family<AsyncValue<MealPlan>, DateRange>((ref, range) {
      final today = ref.watch(todayProvider);
      final meals = ref.watch(mealsProvider);
      final rules = ref.watch(holidayRulesProvider);
      final marks = ref.watch(marksProvider(range));

      // The first that is still loading or has failed, if any.
      for (final value in [meals, rules, marks]) {
        if (!value.hasValue) {
          return value.whenData((_) => throw StateError('There is no value'));
        }
      }
      return AsyncData(
        MealPlan(
          meals: meals.requireValue,
          marks: marks.requireValue,
          rules: rules.requireValue,
          today: today,
        ),
      );
    });

/// Marks of a long gap, which wait for the user's answer.
final unconfirmedMarksProvider = StreamProvider<List<MealMark>>((ref) {
  final ownerId = ref.watch(ownerIdProvider);
  return ownerId == null
      ? Stream.value(const [])
      : ref.watch(markRepositoryProvider).watchUnconfirmed(ownerId);
});

typedef MealDate = ({String mealId, DateTime date});

/// The history of a meal on a date, newest first.
final markHistoryProvider = StreamProvider.autoDispose
    .family<List<MarkChange>, MealDate>(
      (ref, key) =>
          ref.watch(markRepositoryProvider).watchHistory(key.mealId, key.date),
    );
