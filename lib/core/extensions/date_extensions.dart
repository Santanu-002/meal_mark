/// Calendar dates, both included.
typedef DateRange = ({DateTime from, DateTime to});

extension DateRangeExtensions on DateRange {
  Iterable<DateTime> get dates sync* {
    for (var date = from; !date.isAfter(to); date = date.plusDays(1)) {
      yield date;
    }
  }

  bool contains(DateTime date) => !date.isBefore(from) && !date.isAfter(to);
}

extension DateExtensions on DateTime {
  /// The calendar date, at midnight UTC so that no day is 23 or 25 hours long.
  DateTime get dateOnly => DateTime.utc(year, month, day);

  /// The first day of the month [count] months from this one.
  DateTime monthAfter(int count) => DateTime.utc(year, month + count);

  DateTime plusDays(int count) => add(Duration(days: count));

  DateTime orLater(DateTime other) => isAfter(other) ? this : other;

  DateRange get wholeMonth =>
      (from: monthAfter(0), to: monthAfter(1).plusDays(-1));

  /// The week it is in, which starts on [firstWeekday], from 0 for Sunday.
  DateRange wholeWeek(int firstWeekday) {
    final from = plusDays(-((weekday - firstWeekday) % DateTime.daysPerWeek));
    return (from: from, to: from.plusDays(DateTime.daysPerWeek - 1));
  }

  /// The calendar date as text, such as 2026-01-31.
  String get isoDate => toIso8601String().substring(0, 10);
}

/// Reads [DateExtensions.isoDate].
DateTime parseIsoDate(String date) => DateTime.parse('${date}T00:00:00Z');
