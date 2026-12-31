import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_grid.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_plan_view.dart';

/// A month or a week of marks. It opens on the current one.
class MealCalendar extends ConsumerStatefulWidget {
  const MealCalendar({required this.onDayTap, this.vendorId, super.key});

  final ValueChanged<DateTime> onDayTap;

  /// Only meals from this vendor, unless null.
  final String? vendorId;

  @override
  ConsumerState<MealCalendar> createState() => _MealCalendarState();
}

class _MealCalendarState extends ConsumerState<MealCalendar> {
  /// Any date of the month or week that shows.
  late var _date = ref.read(todayProvider);

  CalendarView get _view => ref.read(mealSettingsProvider).view;

  DateRange _rangeOf(DateTime date) => switch (_view) {
    CalendarView.month => date.wholeMonth,
    CalendarView.week => date.wholeWeek(
      MaterialLocalizations.of(context).firstDayOfWeekIndex,
    ),
  };

  void _move(int count) => setState(
    () => _date = switch (_view) {
      CalendarView.month => _date.monthAfter(count),
      CalendarView.week => _date.plusDays(DateTime.daysPerWeek * count),
    },
  );

  void _showToday() => setState(() => _date = ref.read(todayProvider));

  /// Follows today into a new month or week, unless another one shows.
  void _followToday(DateTime? previous, DateTime today) {
    if (previous != null && _rangeOf(previous) == _rangeOf(_date)) {
      setState(() => _date = today);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(todayProvider, _followToday);
    final today = ref.watch(todayProvider);
    final settings = ref.watch(mealSettingsProvider);
    final localizations = MaterialLocalizations.of(context);
    final range = _rangeOf(_date);
    final isMonth = settings.view == CalendarView.month;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          children: [
            // Shrinks to fit, so that the buttons stay under the finger.
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  isMonth
                      ? localizations.formatMonthYear(_date)
                      : '${localizations.formatShortMonthDay(range.from)} – '
                            '${localizations.formatShortMonthDay(range.to)}',
                  style: context.textTheme.titleLarge,
                ),
              ),
            ),
            if (range != _rangeOf(today))
              AppIconButton(
                label: MealsStrings.backToToday,
                icon: Icons.today_rounded,
                onPressed: _showToday,
              ),
            AppIconButton(
              label: isMonth ? MealsStrings.showWeek : MealsStrings.showMonth,
              icon: isMonth
                  ? Icons.calendar_view_week_rounded
                  : Icons.calendar_view_month_rounded,
              onPressed: () => ref
                  .read(mealSettingsProvider.notifier)
                  .save(
                    settings.copyWith(
                      view: isMonth ? CalendarView.week : CalendarView.month,
                    ),
                  ),
            ),
            AppIconButton(
              label: isMonth
                  ? MealsStrings.previousMonth
                  : MealsStrings.previousWeek,
              icon: Icons.chevron_left_rounded,
              onPressed: () => _move(-1),
            ),
            AppIconButton(
              label: isMonth ? MealsStrings.nextMonth : MealsStrings.nextWeek,
              icon: Icons.chevron_right_rounded,
              onPressed: () => _move(1),
            ),
          ],
        ),
        KeepHeight(
          child: MealPlanView(
            range: range,
            builder: (plan) => CalendarGrid(
              range: range,
              plan: plan,
              view: settings.view,
              vendorId: widget.vendorId,
              onDayTap: widget.onDayTap,
            ),
          ),
        ),
      ],
    );
  }
}
