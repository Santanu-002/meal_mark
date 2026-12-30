import 'package:dartx/dartx.dart';
import 'package:equatable/equatable.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

enum DayMealState {
  eaten,
  skipped,

  /// Today or later, and not marked yet.
  upcoming,

  /// The day is over without a mark.
  unmarked,

  /// The day is over without a mark, for a meal where that means not taken.
  notTaken,

  /// Not expected that day.
  off,

  /// Before the meal was added.
  notStarted,
}

/// A meal on a date, with everything a screen needs to show it.
class DayMeal extends Equatable {
  const DayMeal({
    required this.meal,
    required this.date,
    required this.state,
    required this.halfPlates,
    required this.vendorId,
    this.minute,
  });

  final Meal meal;
  final DateTime date;
  final DayMealState state;
  final int halfPlates;
  final String? vendorId;

  /// When it is planned for, in minutes after midnight, if known.
  final int? minute;

  bool get isMarked =>
      state == DayMealState.eaten || state == DayMealState.skipped;

  MealMark toMark(MarkStatus status, {int? halfPlates}) => MealMark(
    mealId: meal.id,
    date: date,
    status: status,
    halfPlates: halfPlates ?? this.halfPlates,
    vendorId: vendorId,
  );

  @override
  List<Object?> get props => [meal, date, state, halfPlates, vendorId, minute];
}

/// Works out which meals apply on a date. Every screen uses it, so they always
/// agree.
class MealPlan {
  MealPlan({
    required this.meals,
    required Iterable<MealMark> marks,
    required this.today,
  }) : _marks = {for (final mark in marks) (mark.mealId, mark.date): mark};

  /// In the user's order.
  final List<Meal> meals;
  final DateTime today;
  final Map<(String, DateTime), MealMark> _marks;

  List<DayMeal> on(DateTime date) => [
    for (final meal in meals)
      if (_resolve(meal, date) case final dayMeal
          when !meal.isArchived || dayMeal.isMarked)
        dayMeal,
  ];

  /// One meal, even if it is archived.
  DayMeal? find(String mealId, DateTime date) {
    final meal = meals.firstOrNullWhere((meal) => meal.id == mealId);
    return meal == null ? null : _resolve(meal, date);
  }

  /// A mark comes first, then the weekday.
  DayMeal _resolve(Meal meal, DateTime date) {
    final mark = _marks[(meal.id, date)];
    final day = meal.dayOn(date);
    final isMarked = mark != null && mark.status != MarkStatus.cleared;

    return DayMeal(
      meal: meal,
      date: date,
      state: switch (mark?.status) {
        MarkStatus.eaten => DayMealState.eaten,
        MarkStatus.skipped => DayMealState.skipped,
        MarkStatus.cleared || null => _unmarkedState(meal, day, date),
      },
      halfPlates: isMarked ? mark.halfPlates : meal.halfPlates,
      vendorId: isMarked ? mark.vendorId : day.vendorId,
      minute: day.isOff ? null : day.minute,
    );
  }

  DayMealState _unmarkedState(Meal meal, MealDay day, DateTime date) {
    if (date.isBefore(meal.startsOn)) return DayMealState.notStarted;
    if (day.isOff) return DayMealState.off;
    if (!date.isBefore(today)) return DayMealState.upcoming;
    return meal.isBlankNotTaken ? DayMealState.notTaken : DayMealState.unmarked;
  }
}
