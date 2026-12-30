import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/presentation/widgets/different_time_row.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';
import 'package:meal_mark/features/meals/presentation/widgets/time_button.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_tile.dart';

/// Chooses a meal's days, with one usual time and other times for single days.
class MealScheduleField extends StatefulWidget {
  const MealScheduleField({
    required this.label,
    required this.times,
    required this.onChanged,
    this.icon,
    this.takenBy = const {},
    super.key,
  });

  final String label;

  /// Shown before the label, to tell several meals apart.
  final IconData? icon;
  final WeekTimes times;
  final ValueChanged<WeekTimes> onChanged;

  /// The weekdays that other vendors provide the meal.
  final Map<int, Vendor> takenBy;

  @override
  State<MealScheduleField> createState() => _MealScheduleFieldState();
}

class _MealScheduleFieldState extends State<MealScheduleField> {
  static const _weekdays = [1, 2, 3, 4, 5, 6, 7];

  late int? _usual = widget.times.usualMinute;

  /// Kept apart from the times, as a new one starts at the usual time.
  late final Set<int> _different = {
    for (final MapEntry(key: weekday, value: minute) in widget.times.entries)
      if (minute != _usual) weekday,
  };

  List<int> get _sameDays => [
    for (final weekday in _weekdays)
      if (widget.times.containsKey(weekday) && !_different.contains(weekday))
        weekday,
  ];

  void _toggle(int weekday) {
    final times = {...widget.times};
    if (times.containsKey(weekday)) {
      times.remove(weekday);
      _different.remove(weekday);
    } else {
      times[weekday] = _usual;
    }
    widget.onChanged(times);
  }

  void _setUsual(int minute) {
    _usual = minute;
    widget.onChanged({
      ...widget.times,
      for (final weekday in _sameDays) weekday: minute,
    });
  }

  void _set(int weekday, int? minute) =>
      widget.onChanged({...widget.times, weekday: minute});

  void _addDifferent() => setState(() => _different.add(_sameDays.last));

  void _removeDifferent(int weekday) {
    _different.remove(weekday);
    _set(weekday, _usual);
  }

  void _moveDifferent(int from, int to) {
    _different
      ..remove(from)
      ..add(to);
    widget.onChanged({...widget.times, from: _usual, to: widget.times[from]});
  }

  @override
  Widget build(BuildContext context) {
    final times = widget.times;
    final names = MaterialLocalizations.of(context);
    final sameDays = _sameDays;
    final takenBy = {
      for (final MapEntry(key: weekday, value: vendor)
          in widget.takenBy.entries)
        if (!times.containsKey(weekday)) weekday: vendor,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.sm,
              children: [
                if (widget.icon case final icon?) RoundIcon(icon),
                Flexible(
                  child: Text(
                    widget.label,
                    style: context.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            TimeButton(minute: _usual, onChanged: _setUsual),
          ],
        ),
        Row(
          spacing: AppSpacing.xs,
          children: [
            for (final weekday in _weekdays)
              Expanded(
                child: WeekdayTile(
                  weekday: weekday,
                  isOn: times.containsKey(weekday),
                  isDifferent: _different.contains(weekday),
                  minute: times[weekday],
                  takenBy: takenBy[weekday],
                  onPressed: () => _toggle(weekday),
                ),
              ),
          ],
        ),
        for (final MapEntry(key: vendor, value: days)
            in takenBy.entries.groupBy((entry) => entry.value).entries)
          Text(
            MealsStrings.takenDays(
              vendor.name,
              days.map((day) => names.shortWeekdayName(day.key)).join(', '),
            ),
            style: context.textTheme.bodySmall,
          ),
        for (final weekday in _weekdays)
          if (_different.contains(weekday))
            DifferentTimeRow(
              key: ValueKey(weekday),
              weekday: weekday,
              minute: times[weekday],
              otherWeekdays: sameDays,
              onWeekdayChanged: (to) => _moveDifferent(weekday, to),
              onMinuteChanged: (minute) => _set(weekday, minute),
              onRemoved: () => _removeDifferent(weekday),
            ),
        // With a single day left, the usual time is enough.
        if (_usual != null && sameDays.length > 1)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: MealsStrings.differentTime,
              icon: const Icon(Icons.add_rounded),
              variant: AppButtonVariant.plain,
              onPressed: _addDifferent,
            ),
          ),
      ],
    );
  }
}
