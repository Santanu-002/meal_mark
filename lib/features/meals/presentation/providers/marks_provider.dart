import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_mark/core/extensions/async_extensions.dart';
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

/// Loads the marks of the month that starts on a date, and of those next to it.
/// While it is listened to, the calendar can move on without waiting.
final marksAroundProvider = Provider.autoDispose
    .family<AsyncValue<void>, DateTime>(
      (ref, month) => [
        for (final count in const [-1, 0, 1])
          ref.watch(marksProvider(month.monthAfter(count).wholeMonth)),
      ].whenAllLoaded(() {}),
    );

/// The meals on any date, to show while their marks load.
final usualPlanProvider = Provider.autoDispose<MealPlan>(
  (ref) => MealPlan(
    meals: ref.watch(mealsProvider).value ?? const [],
    marks: const [],
    today: ref.watch(todayProvider),
  ),
);

/// What to show on any date of a range within two months.
final mealPlanProvider = Provider.autoDispose
    .family<AsyncValue<MealPlan>, DateRange>((ref, range) {
      final today = ref.watch(todayProvider);
      final meals = ref.watch(mealsProvider);
      final rules = ref.watch(holidayRulesProvider);
      // By whole months, so that every range in one shares its marks.
      final marks = [
        for (final month in {range.from.wholeMonth, range.to.wholeMonth})
          ref.watch(marksProvider(month)),
      ];

      return [meals, rules, ...marks].whenAllLoaded(
        () => MealPlan(
          meals: meals.requireValue,
          marks: marks.expand((marks) => marks.requireValue),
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

/// The history of each meal on a date, by meal ID, newest first.
final markHistoryProvider = StreamProvider.autoDispose
    .family<Map<String, List<MarkChange>>, DateTime>((ref, date) {
      final ownerId = ref.watch(ownerIdProvider);
      return ownerId == null
          ? Stream.value(const {})
          : ref
                .watch(markRepositoryProvider)
                .watchHistory(ownerId, date)
                .map(
                  (changes) => changes.groupBy((change) => change.mark.mealId),
                );
    });
