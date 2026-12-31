import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/meals/presentation/widgets/holiday_list.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks when meals are off.
class DaysOffStep extends ConsumerWidget {
  const DaysOffStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return ListView(
      children: [
        const SurveyQuestion(
          title: SurveyStrings.daysOffTitle,
          message: SurveyStrings.daysOffMessage,
        ),
        HolidayList(
          rules: draft.rules,
          meals: draft.meals,
          vendors: draft.vendors,
          onSaved: survey.saveRule,
          onRemoved: (rule) => survey.removeRule(rule.id),
        ),
      ],
    );
  }
}
