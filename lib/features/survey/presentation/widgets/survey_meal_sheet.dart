import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_sheet.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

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
