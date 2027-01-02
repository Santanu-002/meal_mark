import 'package:meal_mark/core/extensions/iterable_extensions.dart';

/// The weekdays of a meal, from 1 for Monday to 7 for Sunday, each with its
/// time in minutes after midnight, or null if that is not known.
typedef WeekTimes = Map<int, int?>;

extension WeekTimesX on WeekTimes {
  /// The most common time.
  int? get usualMinute => values.mostCommon;
}
