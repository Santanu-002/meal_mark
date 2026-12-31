/// Text for how meals are marked.
abstract final class MarkingStrings {
  static const automatic = 'Automatically';
  static const automaticHelp =
      'Meals count as eaten after their time. You only change the days that '
      'were different.';
  static const byHand = 'By hand';
  static const byHandHelp = 'You mark each meal yourself.';

  static const markAutomatically = 'Mark automatically';
  static const markAutomaticallyHelp =
      'Counts as eaten after its time. Without a time, at the end of the day.';
  static const delay = 'Mark it';
  static const markedAutomatically = 'Marked automatically';

  static const offerTitle = 'Mark meals automatically?';
  static const offerMessage =
      'They count as eaten after their time, from now on. You only change the '
      'days that were different.';
  static const keepByHand = 'I’ll mark them myself';

  static const gapTitle = 'Did you eat as usual?';
  static const ateAsUsual = 'Yes, as usual';
  static const wasAway = 'I was away';
  static const chooseDays = 'Choose days';
  static const chooseDaysTitle = 'Which days did you eat?';

  static String gapMessage(int meals, String from, String to) =>
      'Not counted yet: ${mealsOf(meals)}, ${from == to ? from : '$from – $to'}.';

  static String markedEarlier(int meals) =>
      '${mealsOf(meals)} from earlier days marked automatically';

  static String mealsOf(int count) => count == 1 ? '1 meal' : '$count meals';

  static String delayOf(int minutes) => switch (minutes) {
    0 => 'At its time',
    < 60 => '$minutes minutes after its time',
    60 => '1 hour after its time',
    _ => '${minutes ~/ 60} hours after its time',
  };
}
