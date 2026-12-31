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
import 'package:meal_mark/features/meals/presentation/widgets/meal_colors.dart';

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

  /// Whole weeks. The dates of other months are null, and leave a gap.
  List<DateTime?> _datesFrom(int firstWeekday) {
    final first = range.from.wholeWeek(firstWeekday).from;
    final last = range.to.wholeWeek(firstWeekday).to;
    return [
      for (var date = first; !date.isAfter(last); date = date.plusDays(1))
        date.isBefore(range.from) || date.isAfter(range.to) ? null : date,
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendors = ref.watch(vendorsByIdProvider);
    final dates = _datesFrom(
      MaterialLocalizations.of(context).firstDayOfWeekIndex,
    );

    return Column(
      spacing: AppSpacing.xs,
      children: [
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
                          colorOf: (item) =>
                              mealColorOf(context, ref, item) ??
                              context.colorScheme.secondary,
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
