import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

/// Picks the dates of days off. Its switch reaches the edges.
class HolidayDatesField extends StatelessWidget {
  const HolidayDatesField({
    required this.dates,
    required this.onChanged,
    super.key,
  });

  final HolidayDates dates;
  final ValueChanged<HolidayDates> onChanged;

  /// Each kind of dates: the current ones, and what the others start with.
  List<HolidayDates> _kinds(DateTime today) {
    final kinds = [
      HolidayDates.range(from: today, to: today),
      const HolidayDates.monthly(weekday: DateTime.saturday, weeks: {2, 4}),
      HolidayDates.alternate(from: today),
    ];
    return [
      for (final kind in kinds)
        kind.runtimeType == dates.runtimeType ? dates : kind,
    ];
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [
      SidePadding(
        child: AppDropdown(
          label: DaysOffStrings.when,
          value: dates,
          options: _kinds(DateTime.now().dateOnly),
          labelOf: DaysOffStrings.kindOf,
          onChanged: onChanged,
        ),
      ),
      switch (dates) {
        final HolidayRange range => _RangeFields(range, onChanged: onChanged),
        final MonthlyHoliday monthly => SidePadding(
          child: _MonthlyFields(monthly, onChanged: onChanged),
        ),
        AlternateHoliday(:final from) => SidePadding(
          child: _DateField(
            label: DaysOffStrings.nextDate,
            value: from,
            onChanged: (from) => onChanged(HolidayDates.alternate(from: from)),
          ),
        ),
      },
    ],
  );
}

class _RangeFields extends StatelessWidget {
  const _RangeFields(this.range, {required this.onChanged});

  final HolidayRange range;
  final ValueChanged<HolidayDates> onChanged;

  @override
  Widget build(BuildContext context) {
    final HolidayRange(:from, :to) = range;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        SidePadding(
          child: _DateField(
            label: DaysOffStrings.from,
            value: from,
            onChanged: (from) => onChanged(
              HolidayDates.range(
                from: from,
                to: to != null && to.isBefore(from) ? from : to,
              ),
            ),
          ),
        ),
        AppSwitchField(
          label: DaysOffStrings.noEnd,
          value: to == null,
          onChanged: (isOpen) => onChanged(
            HolidayDates.range(from: from, to: isOpen ? null : from),
          ),
        ),
        if (to != null)
          SidePadding(
            child: _DateField(
              label: DaysOffStrings.to,
              value: to,
              firstDate: from,
              onChanged: (to) =>
                  onChanged(HolidayDates.range(from: from, to: to)),
            ),
          ),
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
          labelOf: MaterialLocalizations.of(context).weekdayName,
          onChanged: (weekday) => onChanged(monthly.copyWith(weekday: weekday)),
        ),
        LabeledField(
          label: DaysOffStrings.weeks,
          child: Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (var week = 1; week <= 5; week++)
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

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.firstDate,
  });

  final String label;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? firstDate;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().dateOnly;

    return AppDateField(
      label: label,
      value: value,
      // Always wide enough for a date that was picked long ago.
      firstDate: firstDate ?? value.monthAfter(-12),
      lastDate: today.monthAfter(24),
      onChanged: onChanged,
    );
  }
}
