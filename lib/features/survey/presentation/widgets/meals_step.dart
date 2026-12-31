import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meal_suggestions.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_meal_sheet.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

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
      footer: MealSuggestions(meals: meals, onOtherTap: open),
    );
  }
}
