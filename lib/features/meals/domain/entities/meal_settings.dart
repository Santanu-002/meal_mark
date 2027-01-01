import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/extensions/date_extensions.dart';

part 'meal_settings.freezed.dart';

enum CalendarView {
  month,
  week;

  /// The dates that show together with [date]. A week starts on
  /// [firstWeekday], from 0 for Sunday.
  DateRange rangeOf(DateTime date, {required int firstWeekday}) =>
      switch (this) {
        month => date.wholeMonth,
        week => date.wholeWeek(firstWeekday),
      };
}

/// What the colors in the calendar stand for.
enum CalendarColors { vendor, meal }

/// How the user likes to use the app on this device.
@freezed
abstract class MealSettings with _$MealSettings {
  const factory MealSettings({
    @Default(CalendarView.month) CalendarView view,
    @Default(CalendarColors.vendor) CalendarColors colors,

    /// Whether the user has chosen between automatic marking and by hand.
    @Default(false) bool hasChosenMarking,

    /// Whether the user has chosen if payments are tracked.
    @Default(false) bool hasChosenPayments,

    /// Whether the user wants no notifications on this phone, although their
    /// meals would send some.
    @Default(false) bool hasDeclinedNotifications,
  }) = _MealSettings;
}
