import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_day.dart';
import 'package:meal_mark/features/meals/presentation/widgets/month_plan_view.dart';

/// A month of marks. It opens on the current one.
class MonthCalendar extends ConsumerStatefulWidget {
  const MonthCalendar({required this.onDayTap, super.key});

  final ValueChanged<DateTime> onDayTap;

  @override
  ConsumerState<MonthCalendar> createState() => _MonthCalendarState();
}

class _MonthCalendarState extends ConsumerState<MonthCalendar> {
  late var _month = ref.read(todayProvider).monthAfter(0);

  void _move(int months) => setState(() => _month = _month.monthAfter(months));

  /// Follows today into a new month, unless the user is looking at another.
  void _followToday(DateTime? previous, DateTime today) {
    if (previous?.monthAfter(0) == _month) {
      setState(() => _month = today.monthAfter(0));
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(todayProvider, _followToday);

    return Column(
      spacing: AppSpacing.sm,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                MaterialLocalizations.of(context).formatMonthYear(_month),
                style: context.textTheme.titleLarge,
              ),
            ),
            AppIconButton(
              label: MealsStrings.previousMonth,
              icon: Icons.chevron_left_rounded,
              onPressed: () => _move(-1),
            ),
            AppIconButton(
              label: MealsStrings.nextMonth,
              icon: Icons.chevron_right_rounded,
              onPressed: () => _move(1),
            ),
          ],
        ),
        MonthPlanView(
          month: _month,
          builder: (plan) =>
              _MonthGrid(month: _month, plan: plan, onDayTap: widget.onDayTap),
        ),
      ],
    );
  }
}

class _MonthGrid extends ConsumerWidget {
  const _MonthGrid({
    required this.month,
    required this.plan,
    required this.onDayTap,
  });

  final DateTime month;
  final MealPlan plan;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = MaterialLocalizations.of(context);
    final firstWeekday = localizations.firstDayOfWeekIndex;
    final blanks = (month.weekday - firstWeekday) % 7;
    final cells = ((blanks + month.daysInMonth) / 7).ceil() * 7;
    final dates = List.generate(cells, (index) {
      final day = index - blanks + 1;
      return day < 1 || day > month.daysInMonth
          ? null
          : DateTime.utc(month.year, month.month, day);
    });
    final vendors = ref.watch(vendorsByIdProvider);

    return Column(
      spacing: AppSpacing.xs,
      children: [
        ExcludeSemantics(
          child: Row(
            children: [
              for (var day = 0; day < 7; day++)
                Expanded(
                  child: Text(
                    localizations.narrowWeekdays[(firstWeekday + day) % 7],
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelMedium,
                  ),
                ),
            ],
          ),
        ),
        for (final week in dates.chunked(7))
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final date in week)
                Expanded(
                  child: date == null
                      ? const SizedBox.shrink()
                      : CalendarDay(
                          date: date,
                          dayMeals: plan.on(date),
                          vendors: vendors,
                          isToday: date == plan.today,
                          onTap: () => onDayTap(date),
                        ),
                ),
            ],
          ),
      ],
    );
  }
}
