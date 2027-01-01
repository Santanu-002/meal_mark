import 'package:dartx/dartx.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';

part 'meal.freezed.dart';

enum MealIcon {
  breakfast(usualMinute: 8 * Duration.minutesPerHour),
  lunch(usualMinute: 13 * Duration.minutesPerHour),
  snacks(usualMinute: 17 * Duration.minutesPerHour),
  dinner(usualMinute: 20 * Duration.minutesPerHour),
  drink,
  fruit;

  const MealIcon({this.usualMinute});

  /// The time to suggest, in minutes after midnight.
  final int? usualMinute;
}

/// What a meal looks like on one weekday.
@freezed
abstract class MealDay with _$MealDay {
  const factory MealDay({
    String? vendorId,

    /// Minutes after midnight, if known.
    int? minute,
    @Default(false) bool isOff,
  }) = _MealDay;
}

/// A meal the user takes, such as lunch.
@freezed
abstract class Meal with _$Meal {
  const factory Meal({
    required String id,
    required String name,
    required MealIcon icon,

    /// The first day it counts from.
    required DateTime startsOn,

    /// Null if the app chooses it.
    LabelColor? color,

    /// Plates are counted in halves, so that one and a half stays exact.
    @Default(Meal.onePlate) int halfPlates,

    /// A day without a mark means the meal was not taken.
    @Default(true) bool isBlankNotTaken,

    /// Marked automatically from here on, in local time. Everything before is
    /// finished. Null if the user marks it.
    DateTime? autoFrom,

    /// Minutes between the meal and its automatic mark.
    @Default(Meal.usualAutoDelay) int autoDelay,

    /// Tells the user once it is marked automatically.
    @Default(false) bool notifiesWhenMarked,

    /// Seven days, from Monday.
    @Default(Meal.everyDay) List<MealDay> days,
    @Default(false) bool isArchived,
  }) = _Meal;

  const Meal._();

  static const maxNameLength = 30;
  static const onePlate = 2;
  static const maxHalfPlates = 12;
  static const usualAutoDelay = 30;
  static const autoDelays = [0, 15, usualAutoDelay, 60, 120];
  static const everyDay = [
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
  ];

  bool get isAutomatic => autoFrom != null;

  MealDay dayOn(DateTime date) => days[date.weekday - 1];

  /// Suggests a time for the days without one.
  Meal withUsualTimes() => _mapDays(
    (_, day) => day.copyWith(minute: day.minute ?? icon.usualMinute),
  );

  /// Starts automatic marking at [now], which needs times.
  Meal markedFrom(DateTime now) => withUsualTimes().copyWith(autoFrom: now);

  /// An automatic meal needs times, so one that was only suggested for the old
  /// icon follows the new one.
  Meal withIcon(MealIcon icon) {
    final meal = isAutomatic
        ? _mapDays(
            (_, day) => day.minute == this.icon.usualMinute
                ? day.copyWith(minute: icon.usualMinute)
                : day,
          )
        : this;
    return meal.copyWith(icon: icon);
  }

  /// The days it is taken.
  WeekTimes get times => _timesWhere((day) => !day.isOff);

  /// The days [vendorId] provides it.
  WeekTimes timesFrom(String vendorId) =>
      _timesWhere((day) => !day.isOff && day.vendorId == vendorId);

  /// What to suggest when another vendor starts to provide it: the days that
  /// nobody does yet.
  WeekTimes get openTimes {
    final taken = _timesWhere((day) => !day.isOff && day.vendorId == null);
    final open = taken.isEmpty
        ? _timesWhere((day) => day.vendorId == null)
        : taken;
    return open.mapValues((entry) => entry.value ?? icon.usualMinute);
  }

  /// The vendor of most days, if any.
  String? get usualVendorId => days
      .where((day) => !day.isOff)
      .groupBy((day) => day.vendorId)
      .entries
      .maxBy((entry) => entry.value.length)
      ?.key;

  /// Replaces the usual vendor, and leaves the days of others alone.
  Meal withVendor(String? vendorId) {
    final usual = usualVendorId;
    return _mapDays(
      (_, day) =>
          day.vendorId == usual ? day.copyWith(vendorId: vendorId) : day,
    );
  }

  /// Takes it only on the days in [times].
  Meal withTimes(WeekTimes times) => _mapDays(
    (weekday, day) => times.containsKey(weekday)
        ? day.copyWith(minute: times[weekday], isOff: false)
        : day.copyWith(isOff: true),
  );

  /// Lets [vendorId] provide it on the days in [times], also if they were
  /// another vendor's. Its other days are then off, and so are those of a meal
  /// that nobody provided before.
  Meal withTimesFrom(String vendorId, WeekTimes times) {
    if (times.isEmpty) return withoutVendor(vendorId);

    final isNew = days.every((day) => day.vendorId == null);
    return _mapDays((weekday, day) {
      if (times.containsKey(weekday)) {
        return MealDay(vendorId: vendorId, minute: times[weekday]);
      }
      return isNew || day.vendorId == vendorId
          ? day.copyWith(vendorId: null, isOff: true)
          : day;
    });
  }

  /// With no vendor left, it is taken every day again.
  Meal withoutVendor(String vendorId) {
    if (days.none((day) => day.vendorId == vendorId)) return this;

    final isLast = days.every(
      (day) => day.vendorId == null || day.vendorId == vendorId,
    );
    return _mapDays(
      (_, day) => day.copyWith(
        vendorId: day.vendorId == vendorId ? null : day.vendorId,
        isOff: !isLast && day.isOff,
      ),
    );
  }

  WeekTimes _timesWhere(bool Function(MealDay day) test) => {
    for (final (index, day) in days.indexed)
      if (test(day)) index + 1: day.minute,
  };

  Meal _mapDays(MealDay Function(int weekday, MealDay day) change) => copyWith(
    days: [for (final (index, day) in days.indexed) change(index + 1, day)],
  );
}
