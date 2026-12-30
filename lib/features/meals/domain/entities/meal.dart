import 'package:dartx/dartx.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal.freezed.dart';

enum MealIcon { breakfast, lunch, snacks, dinner, drink, fruit }

/// What a meal looks like on one weekday.
@freezed
abstract class MealDay with _$MealDay {
  const factory MealDay({String? vendorId, @Default(false) bool isOff}) =
      _MealDay;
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

    /// Plates are counted in halves, so that one and a half stays exact.
    @Default(Meal.onePlate) int halfPlates,

    /// A day without a mark means the meal was not taken.
    @Default(false) bool isBlankNotTaken,

    /// Seven days, from Monday.
    @Default(Meal.everyDay) List<MealDay> days,
    @Default(false) bool isArchived,
  }) = _Meal;

  const Meal._();

  static const maxNameLength = 30;
  static const onePlate = 2;
  static const maxHalfPlates = 12;
  static const everyDay = [
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
    MealDay(),
  ];

  MealDay dayOn(DateTime date) => days[date.weekday - 1];

  Meal withVendor(String vendorId) =>
      copyWith(days: days.replaceUsual(MealDay(vendorId: vendorId)));

  Meal withoutVendor(String vendorId) => copyWith(
    days: [
      for (final day in days)
        day.vendorId == vendorId ? day.copyWith(vendorId: null) : day,
    ],
  );
}

/// The seven weekdays of a meal, from Monday.
extension MealWeek on List<MealDay> {
  /// The most common day that is not off.
  MealDay get usual =>
      where((day) => !day.isOff)
          .groupBy((day) => day)
          .entries
          .maxBy((entry) => entry.value.length)
          ?.key ??
      const MealDay();

  bool get isSameEveryDay => every((day) => day == first);

  /// Leaves the days that differ from the usual one alone.
  List<MealDay> replaceUsual(MealDay day) {
    final old = usual;
    return [for (final other in this) other == old ? day : other];
  }
}
