import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether meals are marked automatically or by hand.
class MarkingStep extends ConsumerWidget {
  const MarkingStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAutomatic = ref.watch(
      surveyProvider.select((draft) => draft.isAutomatic),
    );
    final choose = ref.read(surveyProvider.notifier).setAutomatic;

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
          onSelected: () => choose(isAutomatic: true),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppOptionTile(
          title: MarkingStrings.byHand,
          message: MarkingStrings.byHandHelp,
          isSelected: !isAutomatic,
          onSelected: () => choose(isAutomatic: false),
        ),
      ],
    );
  }
}
