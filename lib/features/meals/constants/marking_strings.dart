import 'package:meal_mark/features/meals/domain/entities/marking.dart';

/// Text for how meals are marked.
abstract final class MarkingStrings {
  static const automatic = 'Automatically';
  static const automaticHelp =
      'Meals count as eaten after their time. You only change the days that '
      'were different.';
  static const byHand = 'By hand';
  static const byHandHelp = 'You mark each meal yourself.';

  static const marksAlike = 'Same for all meals';
  static const marksAlikeHelp = 'Turn off to set up each meal on its own.';

  static const markAutomatically = 'Mark automatically';
  static const markAutomaticallyHelp =
      'Counts as eaten after its time. Without a time, at the end of the day.';
  static const delay = 'Mark it';
  static const notify = 'Notify me when it’s done';
  static const allowTitle = 'Allow notifications?';
  static const allowMessage =
      'Your phone blocks notifications from Meal Mark. You can allow them in '
      'its settings.';
  static const openSettings = 'Open settings';

  static const changeMark = 'Didn’t eat? Tap to change it.';
  static const openApp = 'Open Meal Mark to keep marking your meals';
  static const openAppReason = 'You haven’t opened it for a week.';
  static const markedAutomatically = 'Marked automatically';

  static const settings = 'Marking & notifications';
  static const differs = 'Different for each meal';
  static const differsHelp =
      'Not all meals are marked the same way. What you choose here changes all '
      'of them.';
  static const noMeals = 'Add a meal first.';

  static const offTitle = 'Notifications are off on this phone';
  static const offMessage =
      'Your meals are set to notify you when they are marked, but this phone '
      'does not allow it.';
  static const turnOn = 'Turn on';
  static const notNow = 'Not now';

  static const offerTitle = 'Mark meals automatically?';
  static const offerMessage =
      'They count as eaten after their time, from now on. You only change the '
      'days that were different.';

  static const gapTitle = 'Did you eat as usual?';
  static const ateAsUsual = 'Yes, as usual';
  static const wasAway = 'I was away';
  static const chooseDays = 'Choose days';
  static const chooseDaysTitle = 'Which days did you eat?';

  static String gapMessage(int meals, String from, String to) =>
      'Not counted yet: ${mealsOf(meals)}, ${from == to ? from : '$from – $to'}.';

  static String markedEarlier(int meals) =>
      '${mealsOf(meals)} from earlier days marked automatically';

  static String markedAsEaten(List<String> meals) {
    final names = switch (meals) {
      [final only] => only,
      [...final others, final last] => '${others.join(', ')} and $last',
      [] => '',
    };
    return '$names marked as eaten';
  }

  static String mealsOf(int count) => count == 1 ? '1 meal' : '$count meals';

  /// For a meal in a list.
  static String summaryOf(Marking marking) =>
      marking.isAutomatic ? delayOf(marking.autoDelay) : byHand;

  static String delayOf(int minutes) => switch (minutes) {
    0 => 'At its time',
    < Duration.minutesPerHour => '$minutes minutes after its time',
    Duration.minutesPerHour => '1 hour after its time',
    _ => '${minutes ~/ Duration.minutesPerHour} hours after its time',
  };
}
