import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_settings.freezed.dart';

enum CalendarView { month, week }

/// What the colors in the calendar stand for.
enum CalendarColors { vendor, meal }

/// How the user likes to see their meals on this device.
@freezed
abstract class MealSettings with _$MealSettings {
  const factory MealSettings({
    @Default(CalendarView.month) CalendarView view,
    @Default(CalendarColors.vendor) CalendarColors colors,

    /// Whether the user has chosen between automatic marking and by hand.
    @Default(false) bool hasChosenMarking,

    /// Whether the user has chosen if payments are tracked.
    @Default(false) bool hasChosenPayments,
  }) = _MealSettings;
}
