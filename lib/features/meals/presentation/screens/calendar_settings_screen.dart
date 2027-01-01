import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/calendar_example.dart';

/// Settings for how the calendar looks.
class CalendarSettingsScreen extends ConsumerWidget {
  const CalendarSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(mealSettingsProvider);
    final save = ref.read(mealSettingsProvider.notifier).save;

    return AppScaffold(
      title: MealsStrings.calendar,
      layout: AppScaffoldLayout.scroll,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          // The same as the button on the calendar itself.
          AppDropdown(
            label: MealsStrings.calendarView,
            value: settings.view,
            options: CalendarView.values,
            labelOf: MealsStrings.viewOf,
            onChanged: (view) => save(settings.copyWith(view: view)),
          ),
          AppDropdown(
            label: MealsStrings.calendarColors,
            value: settings.colors,
            options: CalendarColors.values,
            labelOf: MealsStrings.colorsOf,
            onChanged: (colors) => save(settings.copyWith(colors: colors)),
          ),
          const CalendarExample(),
        ],
      ),
    );
  }
}
