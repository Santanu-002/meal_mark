import 'package:material_ui/material_ui.dart';

/// Names of weekdays, from 1 for Monday, in the phone's language.
extension WeekdayNames on MaterialLocalizations {
  /// Such as Monday. The full date starts with it.
  String weekdayName(int weekday) => _firstPart(formatFullDate, weekday);

  /// Such as Mon. The medium date starts with it.
  String shortWeekdayName(int weekday) => _firstPart(formatMediumDate, weekday);

  // 1 January 2024 was a Monday.
  String _firstPart(String Function(DateTime date) format, int weekday) =>
      format(DateTime(2024, 1, weekday)).split(',').first;
}
