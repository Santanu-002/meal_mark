extension DateExtensions on DateTime {
  /// The calendar date, at midnight UTC so that no day is 23 or 25 hours long.
  DateTime get dateOnly => DateTime.utc(year, month, day);

  /// The first day of the month [count] months from this one.
  DateTime monthAfter(int count) => DateTime.utc(year, month + count);

  /// The calendar date as text, such as 2026-01-31.
  String get isoDate => toIso8601String().substring(0, 10);
}

/// Reads [DateExtensions.isoDate].
DateTime parseIsoDate(String date) => DateTime.parse('${date}T00:00:00Z');
