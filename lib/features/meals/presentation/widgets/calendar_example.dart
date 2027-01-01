import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/example_plan.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_grid.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_legend.dart';
import 'package:meal_mark/features/meals/presentation/widgets/weekday_letters.dart';

/// The calendar as the settings make it look, with the user's own meals. All of
/// them are eaten, so that every color shows.
class CalendarExample extends ConsumerWidget {
  const CalendarExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(activeMealsProvider);
    if (meals.isEmpty) return const SizedBox.shrink();

    final view = ref.watch(mealSettingsProvider).view;
    final today = ref.watch(todayProvider);
    final range = view.rangeOf(
      today,
      firstWeekday: context.localizations.firstDayOfWeekIndex,
    );
    final plan = examplePlanOf(meals, range: range, today: today);

    return LabeledField(
      label: MealsStrings.example,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            // Only to look at. A screen reader gets the legend.
            IgnorePointer(
              child: ExcludeSemantics(
                child: Column(
                  spacing: AppSpacing.xs,
                  children: [
                    const WeekdayLetters(),
                    CalendarGrid(
                      range: range,
                      plan: plan,
                      view: view,
                      vendorId: null,
                      onDayTap: (_) {},
                    ),
                  ],
                ),
              ),
            ),
            CalendarLegend([
              for (final date in range.dates)
                for (final item in plan.on(date))
                  if (item.isMarked) item,
            ]),
          ],
        ),
      ),
    );
  }
}
