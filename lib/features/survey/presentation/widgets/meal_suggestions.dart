import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// Adds a usual meal with one tap, or another one.
class MealSuggestions extends ConsumerWidget {
  const MealSuggestions({
    required this.meals,
    required this.onOtherTap,
    super.key,
  });

  static const _icons = [
    MealIcon.breakfast,
    MealIcon.lunch,
    MealIcon.snacks,
    MealIcon.dinner,
  ];

  final List<Meal> meals;
  final VoidCallback onOtherTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taken = meals.map((meal) => meal.name.toLowerCase()).toSet();

    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        for (final icon in _icons)
          if (MealsStrings.mealIconOf(icon) case final name
              when !taken.contains(name.toLowerCase()))
            AppActionChip(
              icon: AppIcons.add,
              label: name,
              onPressed: () => ref
                  .read(surveyProvider.notifier)
                  .saveMeal(
                    Meal(
                      id: const Uuid().v4(),
                      name: name,
                      icon: icon,
                      startsOn: ref.read(todayProvider),
                    ),
                  ),
            ),
        AppActionChip(
          icon: AppIcons.add,
          label: MealsStrings.addMeal,
          onPressed: onOtherTap,
        ),
      ],
    );
  }
}
