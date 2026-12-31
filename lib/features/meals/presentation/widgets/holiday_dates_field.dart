import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_date_field.dart';
import 'package:meal_mark/features/meals/presentation/widgets/holiday_range_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

enum _Kind {
  range(DaysOffStrings.range),
  monthly(DaysOffStrings.monthly),
  alternate(DaysOffStrings.alternate);

  const _Kind(this.label);

  factory _Kind.of(HolidayDates? dates) => switch (dates) {
    HolidayRange() || null => range,
    MonthlyHoliday() => monthly,
    AlternateHoliday() => alternate,
  };

  final String label;
}

/// Picks the dates of days off. Its switch reaches the edges.
class HolidayDatesField extends StatefulWidget {
  const HolidayDatesField({
    required this.dates,
    required this.onChanged,
    super.key,
  });

  /// Null while a date is missing.
  final HolidayDates? dates;
  final ValueChanged<HolidayDates?> onChanged;

  @override
  State<HolidayDatesField> createState() => _HolidayDatesFieldState();
}

class _HolidayDatesFieldState extends State<HolidayDatesField> {
  static const _secondAndFourthSaturday = MonthlyHoliday(
    weekday: DateTime.saturday,
    weeks: {2, 4},
  );

  late var _kind = _Kind.of(widget.dates);

  void _changeKind(_Kind kind) {
    setState(() => _kind = kind);
    widget.onChanged(kind == _Kind.monthly ? _secondAndFourthSaturday : null);
  }

  @override
  Widget build(BuildContext context) {
    final HolidayDatesField(:dates, :onChanged) = widget;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        SidePadding(
          child: AppDropdown(
            label: DaysOffStrings.when,
            value: _kind,
            options: _Kind.values,
            labelOf: (kind) => kind.label,
            onChanged: _changeKind,
          ),
        ),
        switch (_kind) {
          _Kind.range => HolidayRangeFields(
            range: dates is HolidayRange ? dates : null,
            onChanged: onChanged,
          ),
          _Kind.monthly => SidePadding(
            child: _MonthlyFields(
              dates is MonthlyHoliday ? dates : _secondAndFourthSaturday,
              onChanged: onChanged,
            ),
          ),
          _Kind.alternate => SidePadding(
            child: HolidayDateField(
              label: DaysOffStrings.nextDate,
              value: dates is AlternateHoliday ? dates.from : null,
              onChanged: (from) =>
                  onChanged(HolidayDates.alternate(from: from)),
            ),
          ),
        },
      ],
    );
  }
}

class _MonthlyFields extends StatelessWidget {
  const _MonthlyFields(this.monthly, {required this.onChanged});

  final MonthlyHoliday monthly;
  final ValueChanged<HolidayDates> onChanged;

  @override
  Widget build(BuildContext context) {
    final MonthlyHoliday(:weekday, :weeks) = monthly;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        AppDropdown(
          label: DaysOffStrings.weekday,
          value: weekday,
          options: List.generate(DateTime.daysPerWeek, (index) => index + 1),
          labelOf: context.localizations.weekdayName,
          onChanged: (weekday) => onChanged(monthly.copyWith(weekday: weekday)),
        ),
        LabeledField(
          label: DaysOffStrings.weeks,
          child: Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (var week = 1; week <= HolidayDates.maxWeeks; week++)
                AppChoiceChip(
                  label: DaysOffStrings.week(week),
                  isSelected: weeks.contains(week),
                  onSelected: (isSelected) {
                    final changed = isSelected
                        ? {...weeks, week}
                        : weeks.difference({week});
                    // At least one stays.
                    if (changed.isEmpty) return;
                    onChanged(monthly.copyWith(weeks: changed));
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }
}
