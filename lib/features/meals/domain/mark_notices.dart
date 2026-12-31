import 'package:dartx/dartx.dart';
import 'package:equatable/equatable.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/auto_marker.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// Something to tell the user at a set time, even if the app is closed.
sealed class MarkNotice extends Equatable {
  const MarkNotice(this.at);

  /// In local time.
  final DateTime at;
}

/// [meals] of [date] were marked automatically.
final class MealsMarkedNotice extends MarkNotice {
  const MealsMarkedNotice(super.at, {required this.date, required this.meals});

  final DateTime date;

  /// Their names.
  final List<String> meals;

  @override
  List<Object?> get props => [at, date, meals];
}

/// The app was not opened for so long that it is about to ask what was eaten.
final class OpenAppNotice extends MarkNotice {
  const OpenAppNotice(super.at);

  @override
  List<Object?> get props => [at];
}

/// Meals without a time are marked at midnight, which is no time to notify.
const _morningHour = 8;

/// The dates to plan notices for. It starts with yesterday, whose last meals
/// may be marked after midnight.
DateRange noticeDatesFrom(DateTime today) =>
    (from: today.plusDays(-1), to: today.plusDays(AutoMarker.maxGapDays - 1));

/// What to tell the user in the coming days, if the plan stays as it is. It
/// includes meals that were just marked, as their notice may still be on its way.
List<MarkNotice> findMarkNotices(MealPlan plan) {
  final (:from, :to) = noticeDatesFrom(plan.today);
  final meals = [
    for (var date = from; !date.isAfter(to); date = date.plusDays(1))
      for (final dayMeal in plan.on(date))
        if (dayMeal.meal.notifiesWhenMarked &&
            (dayMeal.isMarkedByApp || plan.isAutoMarked(dayMeal)))
          dayMeal,
  ];
  final groups = meals.groupBy((dayMeal) => (dayMeal.date, _timeOf(dayMeal)));

  return [
    for (final MapEntry(key: (date, at), value: meals) in groups.entries)
      MealsMarkedNotice(
        at,
        date: date,
        meals: [for (final dayMeal in meals) dayMeal.meal.name],
      ),
    if (meals.any(plan.isAutoMarked)) OpenAppNotice(_morningAfter(to)),
  ];
}

DateTime _timeOf(DayMeal dayMeal) =>
    dayMeal.minute == null ? _morningAfter(dayMeal.date) : dayMeal.dueAt;

DateTime _morningAfter(DateTime date) =>
    DateTime(date.year, date.month, date.day + 1, _morningHour);
