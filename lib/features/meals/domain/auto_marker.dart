import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// What automatic marking has to save.
typedef CatchUp = ({
  List<MealMark> marks,

  /// The new [Meal.autoFrom] of the meals that moved on, by meal ID.
  Map<String, DateTime> autoFrom,

  /// When the next mark of today is due.
  DateTime? nextDue,
});

/// Works out which automatic marks are due. It goes through every unfinished
/// date, so it does not matter how long the app was closed.
class AutoMarker {
  AutoMarker({
    required this.meals,
    required Iterable<MealMark> marks,
    required List<HolidayRule> rules,
    required this.now,
  }) : _plan = MealPlan(
         meals: meals,
         marks: marks,
         rules: rules,
         today: now.dateOnly,
       ),
       _taken = {
         for (final mark in marks)
           if (mark.status != MarkStatus.planned) (mark.mealId, mark.date),
       };

  /// After a longer gap, the user is asked before its meals count.
  static const maxGapDays = 7;

  final List<Meal> meals;

  /// In local time.
  final DateTime now;
  final MealPlan _plan;

  /// What the user or the app marked before, even if it was cleared. It is
  /// never replaced.
  final Set<(String, DateTime)> _taken;

  /// Before the plan changes, [isPlanChanging] keeps the new plan from marking
  /// what the old one had off today.
  CatchUp run({bool isPlanChanging = false}) {
    final today = now.dateOnly;
    final due = <DayMeal>[];
    final autoFrom = <String, DateTime>{};
    DateTime? nextDue;

    for (final meal in meals) {
      final from = meal.autoFrom;
      if (from == null || meal.isArchived) continue;

      DateTime? unfinished;
      for (final date in _datesUntil(today, from.dateOnly)) {
        final dayMeal = _plan.find(meal.id, date)!;
        if (!_canMark(dayMeal, from)) continue;

        final dueAt = _dueAt(dayMeal);
        if (!dueAt.isAfter(now)) {
          due.add(dayMeal);
          continue;
        }
        unfinished ??= date;
        if (nextDue == null || dueAt.isBefore(nextDue)) nextDue = dueAt;
      }

      final next = unfinished == null && isPlanChanging
          ? now
          : _startOf(unfinished ?? today);
      if (next.isAfter(from)) autoFrom[meal.id] = next;
    }

    final isLongGap = due.any(
      (dayMeal) => today.difference(dayMeal.date).inDays > maxGapDays,
    );
    return (
      marks: [
        for (final dayMeal in due)
          dayMeal
              .toMark(
                isLongGap && dayMeal.date.isBefore(today)
                    ? MarkStatus.unconfirmed
                    : MarkStatus.eaten,
              )
              .copyWith(isAutomatic: true),
      ],
      autoFrom: autoFrom,
      nextDue: nextDue,
    );
  }

  bool _canMark(DayMeal dayMeal, DateTime from) =>
      dayMeal.isExpected &&
      !_taken.contains((dayMeal.meal.id, dayMeal.date)) &&
      !_timeOf(dayMeal).isBefore(from);

  static DateTime _startOf(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime _timeOf(DayMeal dayMeal) =>
      dayMeal.toMark(MarkStatus.eaten).time;

  /// Without a time, it is due as soon as the day is over.
  static DateTime _dueAt(DayMeal dayMeal) => _timeOf(
    dayMeal,
  ).add(Duration(minutes: dayMeal.minute == null ? 0 : dayMeal.meal.autoDelay));

  static Iterable<DateTime> _datesUntil(DateTime last, DateTime first) sync* {
    for (var date = first; !date.isAfter(last); date = date.plusDays(1)) {
      yield date;
    }
  }
}
