import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/presentation/widgets/meal_form.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// Adds a meal to the survey's answers, or edits the one with [mealId].
class SurveyMealScreen extends ConsumerWidget {
  const SurveyMealScreen({this.mealId, super.key});

  final String? mealId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(surveyProvider).meals;
    final survey = ref.read(surveyProvider.notifier);

    return MealForm(
      meal: meals.firstOrNullWhere((meal) => meal.id == mealId),
      others: meals.where((meal) => meal.id != mealId),
      onSaved: survey.saveMeal,
      onRemoved: (meal) => survey.removeMeal(meal.id),
    );
  }
}
