import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meal_marking_sheet.dart';

/// The survey's meals, each with how it is marked. Tapping one changes that.
class MealMarkingList extends ConsumerWidget {
  const MealMarkingList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    Future<void> open(Meal meal) async {
      final marking = await showAppSheet<Marking>(
        context,
        MealMarkingSheet(mealName: meal.name, marking: draft.markingOf(meal)),
      );
      if (marking != null) survey.setMarkingOf(meal, marking);
    }

    return LabeledField(
      label: MealsStrings.meals,
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          for (final meal in draft.meals)
            AppCardTile(
              key: ValueKey(meal.id),
              leading: RoundIcon(meal.icon.data),
              title: meal.name,
              subtitle: Text(MarkingStrings.summaryOf(draft.markingOf(meal))),
              onTap: () => open(meal),
            ),
        ],
      ),
    );
  }
}
