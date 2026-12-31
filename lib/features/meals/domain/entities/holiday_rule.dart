import 'package:freezed_annotation/freezed_annotation.dart';

part 'holiday_rule.freezed.dart';

/// The dates of a [HolidayRule].
@freezed
sealed class HolidayDates with _$HolidayDates {
  /// From one date to another, both included, or until the user ends it.
  const factory HolidayDates.range({required DateTime from, DateTime? to}) =
      HolidayRange;

  /// Some weekdays of every month, such as the 2nd and 4th Saturday.
  const factory HolidayDates.monthly({
    required int weekday,

    /// From 1 for the first to [HolidayDates.maxWeeks] for the last.
    required Set<int> weeks,
  }) = MonthlyHoliday;

  /// Every second week, starting on [from].
  const factory HolidayDates.alternate({required DateTime from}) =
      AlternateHoliday;

  const HolidayDates._();

  /// Days from one [AlternateHoliday] to the next.
  static const alternateDays = 2 * DateTime.daysPerWeek;

  /// How often a weekday can come in one month.
  static const maxWeeks = 5;

  bool includes(DateTime date) => switch (this) {
    HolidayRange(:final from, :final to) =>
      !date.isBefore(from) && (to == null || !date.isAfter(to)),
    MonthlyHoliday(:final weekday, :final weeks) =>
      date.weekday == weekday &&
          weeks.contains((date.day - 1) ~/ DateTime.daysPerWeek + 1),
    AlternateHoliday(:final from) =>
      !date.isBefore(from) && date.difference(from).inDays % alternateDays == 0,
  };
}

/// Days on which meals are off, or one meal is at another time.
@freezed
abstract class HolidayRule with _$HolidayRule {
  const factory HolidayRule({
    required String id,
    required HolidayDates dates,

    /// Only this meal.
    String? mealId,

    /// Only meals from this vendor.
    String? vendorId,

    /// The time instead of the usual one. Null means no meal.
    int? minute,
  }) = _HolidayRule;

  const HolidayRule._();

  bool get isForAll => mealId == null && vendorId == null;

  bool applies({
    required String mealId,
    required String? vendorId,
    required DateTime date,
  }) =>
      (this.mealId == null || this.mealId == mealId) &&
      (this.vendorId == null || this.vendorId == vendorId) &&
      dates.includes(date);
}
