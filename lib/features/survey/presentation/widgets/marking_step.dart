import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_choice.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether meals are marked automatically or by hand. It reaches the edges,
/// for its switch.
class MarkingStep extends ConsumerWidget {
  const MarkingStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListView(
    children: [
      const SidePadding(
        child: SurveyQuestion(
          title: SurveyStrings.markingTitle,
          message: SurveyStrings.markingMessage,
        ),
      ),
      MarkingChoice(
        marking: ref.watch(surveyProvider.select((draft) => draft.marking)),
        onChanged: ref.read(surveyProvider.notifier).setMarking,
      ),
    ],
  );
}
