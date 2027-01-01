import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_marking_fields.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_mode_field.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meal_marking_list.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether meals are marked automatically or by hand, and whether that is
/// the same for all of them. It reaches the edges, for its switches.
class MarkingStep extends ConsumerWidget {
  const MarkingStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);
    final marking = draft.marking;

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
            SidePadding(
              child: MarkingModeField(
                isAutomatic: marking.isAutomatic,
                onChanged: (isAutomatic) => survey.setMarking(
                  marking.copyWith(isAutomatic: isAutomatic),
                ),
              ),
            ),
            if (draft.asksMarksAlike)
              AppSwitchField(
                label: SurveyStrings.marksAlike,
                help: SurveyStrings.marksAlikeHelp,
                value: draft.marksAlike,
                onChanged: (marksAlike) =>
                    survey.setMarksAlike(marksAlike: marksAlike),
              ),
            if (draft.marksSeparately)
              const SidePadding(child: MealMarkingList())
            else if (marking.isAutomatic)
              AutoMarkingFields(marking: marking, onChanged: survey.setMarking),
          ],
        ),
      ],
    );
  }
}
