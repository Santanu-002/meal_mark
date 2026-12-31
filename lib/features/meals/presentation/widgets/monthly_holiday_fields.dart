import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/days_off_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_names.dart';

/// Asks for the weekday and the weeks of the month that are off.
class MonthlyHolidayFields extends StatelessWidget {
  const MonthlyHolidayFields(
    this.monthly, {
    required this.onChanged,
    super.key,
  });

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
