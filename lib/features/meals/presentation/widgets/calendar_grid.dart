import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_day.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// The dates of [range] in weeks, each with its meals.
class CalendarGrid extends ConsumerWidget {
  const CalendarGrid({
    required this.range,
    required this.plan,
    required this.view,
    required this.vendorId,
    required this.onDayTap,
    super.key,
  });

  final DateRange range;
  final MealPlan plan;
  final CalendarView view;
  final String? vendorId;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = MaterialLocalizations.of(context);
    final firstWeekday = localizations.firstDayOfWeekIndex;
    final first = range.from.wholeWeek(firstWeekday).from;
    final last = range.to.wholeWeek(firstWeekday).to;
    final dates = [
      for (var date = first; !date.isAfter(last); date = date.plusDays(1))
        // Other months leave a gap.
        date.isBefore(range.from) || date.isAfter(range.to) ? null : date,
    ];
    final vendors = ref.watch(vendorsByIdProvider);
    final colors = ref.watch(
      mealSettingsProvider.select((settings) => settings.colors),
    );

    Color colorOf(DayMeal item) => switch (colors) {
      CalendarColors.vendor =>
        vendors[item.vendorId]?.color.of(context) ??
            context.colorScheme.secondary,
      CalendarColors.meal =>
        context.colors.vendors[plan.meals.indexOf(item.meal) %
            context.colors.vendors.length],
    };

    return Column(
      spacing: AppSpacing.xs,
      children: [
        ExcludeSemantics(
          child: Row(
            children: [
              for (var day = 0; day < DateTime.daysPerWeek; day++)
                Expanded(
                  child: Text(
                    localizations.narrowWeekdays[(firstWeekday + day) %
                        DateTime.daysPerWeek],
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelMedium,
                  ),
                ),
            ],
          ),
        ),
        for (final week in dates.chunked(DateTime.daysPerWeek))
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final date in week)
                Expanded(
                  child: date == null
                      ? const SizedBox.shrink()
                      : CalendarDay(
                          date: date,
                          dayMeals: plan.on(date, vendorId: vendorId),
                          vendors: vendors,
                          colorOf: colorOf,
                          hasIcons: view == CalendarView.week,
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
