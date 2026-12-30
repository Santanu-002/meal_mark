import 'package:material_ui/material_ui.dart';

/// Times of day are stored as minutes after midnight.
extension MinuteOfDay on int {
  TimeOfDay get asTime => TimeOfDay(hour: this ~/ 60, minute: this % 60);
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
