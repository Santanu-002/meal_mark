import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_choice.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_marking_list.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether meals are marked automatically or by hand: all of them alike,
/// or each on its own. It reaches the edges, for its switches.
class MarkingStep extends ConsumerWidget {
  const MarkingStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return ListView(
      children: [
        const SidePadding(
          child: SurveyQuestion(
            title: SurveyStrings.markingTitle,
            message: SurveyStrings.markingMessage,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            if (draft.meals.length > 1)
              AppSwitchField(
                label: MarkingStrings.marksAlike,
                help: MarkingStrings.marksAlikeHelp,
                value: draft.marksAlike,
                onChanged: (marksAlike) =>
                    survey.setMarksAlike(marksAlike: marksAlike),
              ),
            if (draft.marksSeparately)
              SidePadding(
                child: MealMarkingList(
                  meals: draft.meals,
                  markingOf: draft.markingOf,
                  onChanged: survey.setMarkingOf,
                ),
              )
            else
              MarkingChoice(
                marking: draft.marking,
                onChanged: survey.setMarking,
              ),
          ],
        ),
      ],
    );
  }
}
