import 'package:dartx/dartx.dart';

/// The weekdays of a meal, from 1 for Monday to 7 for Sunday, each with its
/// time in minutes after midnight, or null if that is not known.
typedef WeekTimes = Map<int, int?>;

extension WeekTimesX on WeekTimes {
  /// The most common time.
  int? get usualMinute => values
      .groupBy((minute) => minute)
      .entries
      .maxBy((entry) => entry.value.length)
      ?.key;
}
