import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/presentation/widgets/auto_delay_dropdown.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether meals are marked automatically or by hand.
class MarkingStep extends ConsumerWidget {
  const MarkingStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SurveyDraft(:isAutomatic, :autoDelay) = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return ListView(
      children: [
        const SurveyQuestion(
          title: SurveyStrings.markingTitle,
          message: SurveyStrings.markingMessage,
        ),
        AppOptionTile(
          title: MarkingStrings.automatic,
          message: MarkingStrings.automaticHelp,
          isSelected: isAutomatic,
          onSelected: () => survey.setAutomatic(isAutomatic: true),
        ),
        if (isAutomatic)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: AutoDelayDropdown(
              minutes: autoDelay,
              onChanged: survey.setAutoDelay,
            ),
          )
        else
          const SizedBox(height: AppSpacing.sm),
        AppOptionTile(
          title: MarkingStrings.byHand,
          message: MarkingStrings.byHandHelp,
          isSelected: !isAutomatic,
          onSelected: () => survey.setAutomatic(isAutomatic: false),
        ),
      ],
    );
  }
}
