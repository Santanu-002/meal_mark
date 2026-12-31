import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_sheet.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Adds a meal to the survey's answers, or edits [meal].
void openSurveyMeal(BuildContext context, WidgetRef ref, Meal? meal) {
  final survey = ref.read(surveyProvider.notifier);
  showAppSheet(
    context,
    MealSheet(
      meal: meal,
      others: ref.read(surveyProvider).meals.where((other) => other != meal),
      onSaved: survey.saveMeal,
      onRemoved: (meal) => survey.removeMeal(meal.id),
    ),
  );
}

/// Asks which meals the user takes.
class MealsStep extends ConsumerWidget {
  const MealsStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(surveyProvider).meals;
    final survey = ref.read(surveyProvider.notifier);

    void open([Meal? meal]) => openSurveyMeal(context, ref, meal);

    return MealList(
      meals: meals,
      onTap: open,
      onReordered: survey.setMeals,
      header: const SurveyQuestion(
        title: SurveyStrings.mealsTitle,
        message: SurveyStrings.mealsMessage,
      ),
      footer: _Suggestions(meals: meals, onOtherTap: open),
    );
  }
}

class _Suggestions extends ConsumerWidget {
  const _Suggestions({required this.meals, required this.onOtherTap});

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
              icon: Icons.add_rounded,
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
          icon: Icons.add_rounded,
          label: MealsStrings.addMeal,
          onPressed: onOtherTap,
        ),
      ],
    );
  }
}
