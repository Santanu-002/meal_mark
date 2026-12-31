import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';

/// Text for days off.
abstract final class DaysOffStrings {
  static const daysOff = 'Days off';
  static const add = 'Add days off';
  static const edit = 'Edit days off';
  static const none =
      'Add when you are away, holidays, or days such as the 2nd and 4th '
      'Saturday.';
  static const removeTitle = 'Remove these days off?';
  static const removeMessage =
      'Your usual meals apply again. Days you already marked are kept.';

  static const when = 'When?';
  static const from = 'From';
  static const to = 'Until';
  static const noEnd = 'I don’t know when it ends';
  static const weekday = 'Day';
  static const weeks = 'Which weeks of the month?';
  static const nextDate = 'Next day off';
  static const whichMeals = 'Which meals?';
  static const allMeals = 'All meals';
  static const otherTime = 'Eat at another time instead';
  static const time = 'Time that day';

  static const currentTitle = 'Your meals are off';
  static const currentOpen = 'Until you are back';
  static const back = 'I’m back';

  static const skipTitle = 'Skip meals already marked?';
  static const skip = 'Skip them';

  static String until(String date) => 'Until $date';
  static String since(String date) => 'From $date';
  static String mealsFrom(String provider) => 'Meals from $provider';
  static String at(String time) => 'At $time';
  static String everySecond(String weekday, String from) =>
      'Every second $weekday, from $from';

  static String skipMessage(int meals) =>
      '${MarkingStrings.mealsOf(meals)} on these days counted automatically '
      'as eaten.';

  static String week(int week) =>
      const ['1st', '2nd', '3rd', '4th', '5th'][week - 1];

  static String everyWeek(Iterable<int> weeks, String weekday) =>
      weeks.length == 5
      ? 'Every $weekday'
      : '${weeks.map(week).join(', ')} $weekday of the month';

  static String kindOf(HolidayDates dates) => switch (dates) {
    HolidayRange() => 'Away or a holiday',
    MonthlyHoliday() => 'Some weeks of the month',
    AlternateHoliday() => 'Every second week',
  };
}
