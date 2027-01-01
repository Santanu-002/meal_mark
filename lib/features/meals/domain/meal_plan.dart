import 'package:dartx/dartx.dart';
import 'package:equatable/equatable.dart';

import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';

enum DayMealState {
  eaten,
  skipped,

  /// Today or later, and not marked yet.
  upcoming,

  /// The day is over without a mark, or its mark needs to be confirmed.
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
    this.isAutomatic = false,
    this.isPlanned = false,
    this.pricePaise,
    this.isCharged = false,
  });

  final Meal meal;
  final DateTime date;
  final DayMealState state;
  final int halfPlates;
  final String? vendorId;

  /// When it is planned for, in minutes after midnight, if known.
  final int? minute;

  /// Marked by the app.
  final bool isAutomatic;

  /// Changed in advance, for this date only.
  final bool isPlanned;

  /// The price of a plate, if it is not the usual one.
  final int? pricePaise;

  /// Skipped, but still to be paid for.
  final bool isCharged;

  /// Whether the app marked it as eaten, and the user did not change that.
  bool get isMarkedByApp => state == DayMealState.eaten && isAutomatic;

  bool get isMarked =>
      state == DayMealState.eaten || state == DayMealState.skipped;

  /// Whether the user is still to eat it, or was and did not mark it.
  bool get isExpected => switch (state) {
    DayMealState.upcoming ||
    DayMealState.unmarked ||
    DayMealState.notTaken => true,
    _ => false,
  };

  /// When it is marked, if that is automatic. Without a time, as soon as the
  /// day is over.
  DateTime get dueAt =>
      _time.add(Duration(minutes: minute == null ? 0 : meal.autoDelay));

  DateTime get _time => toMark(MarkStatus.eaten).time;

  /// How it is marked now: cleared if it is not.
  MarkStatus get status => switch (state) {
    DayMealState.eaten => MarkStatus.eaten,
    DayMealState.skipped => MarkStatus.skipped,
    _ when isPlanned => MarkStatus.planned,
    _ => MarkStatus.cleared,
  };

  /// A mark by the user.
  MealMark toMark(MarkStatus status, {int? halfPlates}) => MealMark(
    mealId: meal.id,
    date: date,
    status: status,
    halfPlates: halfPlates ?? this.halfPlates,
    vendorId: vendorId,
    minute: minute,
    pricePaise: pricePaise,
    isCharged: status == MarkStatus.skipped && isCharged,
  );

  @override
  List<Object?> get props => [
    meal,
    date,
    state,
    halfPlates,
    vendorId,
    minute,
    isAutomatic,
    isPlanned,
    pricePaise,
    isCharged,
  ];
}

extension DayMeals on List<DayMeal> {
  /// Whether every meal the user has by then is off. One that was eaten anyway
  /// makes it a usual day.
  bool get isDayOff {
    final started = where((item) => item.state != DayMealState.notStarted);
    return started.isNotEmpty &&
        started.every((item) => item.state == DayMealState.off);
  }
}

/// Works out which meals apply on a date. Every screen uses it, so they always
/// agree.
class MealPlan {
  MealPlan({
    required this.meals,
    required Iterable<MealMark> marks,
    required this.today,
    this.rules = const [],
  }) : _marks = {for (final mark in marks) (mark.mealId, mark.date): mark};

  /// In the user's order.
  final List<Meal> meals;
  final DateTime today;
  final List<HolidayRule> rules;
  final Map<(String, DateTime), MealMark> _marks;

  /// Only meals from [vendorId], unless it is null.
  List<DayMeal> on(DateTime date, {String? vendorId}) => [
    for (final meal in meals)
      if (_resolve(meal, date) case final dayMeal
          when (!meal.isArchived || dayMeal.isMarked) &&
              (vendorId == null || dayMeal.vendorId == vendorId))
        dayMeal,
  ];

  /// One meal, even if it is archived.
  DayMeal? find(String mealId, DateTime date) {
    final meal = meals.firstOrNullWhere((meal) => meal.id == mealId);
    return meal == null ? null : _resolve(meal, date);
  }

  /// Whether [dayMeal] is to be marked automatically, sooner or later. What was
  /// marked before stays as it is, even if it was cleared.
  bool isAutoMarked(DayMeal dayMeal) {
    final from = dayMeal.meal.autoFrom;
    return from != null &&
        !dayMeal.meal.isArchived &&
        dayMeal.isExpected &&
        !dayMeal._time.isBefore(from) &&
        switch (_marks[(dayMeal.meal.id, dayMeal.date)]?.status) {
          null || MarkStatus.planned => true,
          _ => false,
        };
  }

  /// A mark or a change for that date comes first, then the weekday, then the
  /// holidays.
  DayMeal _resolve(Meal meal, DateTime date) {
    final saved = _marks[(meal.id, date)];
    final mark = saved?.status == MarkStatus.cleared ? null : saved;
    final day = _dayOf(meal, date);

    return DayMeal(
      meal: meal,
      date: date,
      state: switch (mark?.status) {
        MarkStatus.eaten => DayMealState.eaten,
        MarkStatus.skipped => DayMealState.skipped,
        MarkStatus.unconfirmed => DayMealState.unmarked,
        MarkStatus.planned => _blankState(meal, date),
        MarkStatus.cleared ||
        null when date.isBefore(meal.startsOn) => DayMealState.notStarted,
        MarkStatus.cleared || null when day.isOff => DayMealState.off,
        MarkStatus.cleared || null => _blankState(meal, date),
      },
      halfPlates: mark?.halfPlates ?? meal.halfPlates,
      vendorId: mark == null ? day.vendorId : mark.vendorId,
      minute: mark?.minute ?? (day.isOff ? null : day.minute),
      isAutomatic: mark?.isAutomatic ?? false,
      isPlanned: mark?.status == MarkStatus.planned,
      pricePaise: mark?.pricePaise,
      isCharged: mark?.isCharged ?? false,
    );
  }

  /// The weekday, changed by any holidays. A day off beats another time.
  MealDay _dayOf(Meal meal, DateTime date) {
    final day = meal.dayOn(date);
    if (day.isOff) return day;

    final minutes = [
      for (final rule in rules)
        if (rule.applies(mealId: meal.id, vendorId: day.vendorId, date: date))
          rule.minute,
    ];
    if (minutes.isEmpty) return day;
    return minutes.contains(null)
        ? day.copyWith(isOff: true)
        : day.copyWith(minute: minutes.last);
  }

  DayMealState _blankState(Meal meal, DateTime date) {
    if (!date.isBefore(today)) return DayMealState.upcoming;
    return meal.isBlankNotTaken ? DayMealState.notTaken : DayMealState.unmarked;
  }
}
