import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_strings.dart';

/// Times of day are stored as minutes after midnight.
extension MinuteOfDay on int {
  TimeOfDay get asTime => TimeOfDay(hour: this ~/ 60, minute: this % 60);
}

extension MomentX on DateTime {
  String formatTime(BuildContext context) =>
      TimeOfDay.fromDateTime(this).format(context);

  /// Such as "Today, 9:10 pm" or "12 Jan, 9:10 pm".
  String formatMoment(BuildContext context, {bool isInSentence = false}) {
    final date = switch (this) {
      _ when !DateUtils.isSameDay(this, DateTime.now()) =>
        MaterialLocalizations.of(context).formatShortMonthDay(this),
      _ when isInSentence => AppStrings.todayInSentence,
      _ => AppStrings.today,
    };
    return '$date, ${formatTime(context)}';
  }
}

extension TimeOfDayX on TimeOfDay {
  int get minuteOfDay => hour * 60 + minute;

  /// Without AM or PM, for tight spaces.
  String formatShort(BuildContext context) {
    final hour = MediaQuery.alwaysUse24HourFormatOf(context)
        ? this.hour
        : (hourOfPeriod == 0 ? 12 : hourOfPeriod);
    return '$hour:${minute.toString().padLeft(2, '0')}';
  }
}
