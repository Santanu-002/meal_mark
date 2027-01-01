import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_marking_sheet.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// Meals, each with how it is marked. Tapping one changes that.
class MealMarkingList extends StatelessWidget {
  const MealMarkingList({
    required this.meals,
    required this.markingOf,
    required this.onChanged,
    super.key,
  });

  final List<Meal> meals;
  final Marking Function(Meal meal) markingOf;
  final void Function(Meal meal, Marking marking) onChanged;

  @override
  Widget build(BuildContext context) {
    Future<void> open(Meal meal) async {
      final marking = await showAppSheet<Marking>(
        context,
        MealMarkingSheet(mealName: meal.name, marking: markingOf(meal)),
      );
      if (marking != null) onChanged(meal, marking);
    }

    return LabeledField(
      label: MealsStrings.meals,
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          for (final meal in meals)
            AppCardTile(
              key: ValueKey(meal.id),
              leading: RoundIcon(
                meal.icon.data,
                color: meal.color?.of(context),
              ),
              title: meal.name,
              subtitle: Text(MarkingStrings.summaryOf(markingOf(meal))),
              onTap: () => open(meal),
            ),
        ],
      ),
    );
  }
}
