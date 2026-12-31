import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';

/// Times of day are stored as minutes after midnight.
extension MinuteOfDay on int {
  TimeOfDay get asTime => TimeOfDay(
    hour: this ~/ TimeOfDay.minutesPerHour,
    minute: this % TimeOfDay.minutesPerHour,
  );
}

extension MomentX on DateTime {
  String formatTime(BuildContext context) =>
      TimeOfDay.fromDateTime(this).format(context);

  /// Such as "Today, 9:10 pm" or "12 Jan, 9:10 pm".
  String formatMoment(BuildContext context, {bool isInSentence = false}) {
    final date = switch (this) {
      _ when !DateUtils.isSameDay(this, DateTime.now()) =>
        context.localizations.formatShortMonthDay(this),
      _ when isInSentence => AppStrings.todayInSentence,
      _ => AppStrings.today,
    };
    return '$date, ${formatTime(context)}';
  }
}

extension TimeOfDayX on TimeOfDay {
  int get minuteOfDay => hour * TimeOfDay.minutesPerHour + minute;

  /// Without AM or PM, for tight spaces.
  String formatShort(BuildContext context) {
    final hour = MediaQuery.alwaysUse24HourFormatOf(context)
        ? this.hour
        : (hourOfPeriod == 0 ? TimeOfDay.hoursPerPeriod : hourOfPeriod);
    return '$hour:${minute.toString().padLeft(2, '0')}';
  }
}
