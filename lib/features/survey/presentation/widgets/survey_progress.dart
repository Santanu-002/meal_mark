import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// How many questions of the survey are answered.
class SurveyProgress extends ConsumerWidget {
  const SurveyProgress({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final number = draft.steps.indexOf(draft.step) + 1;
    final total = draft.steps.length;

    return LinearProgressIndicator(
      value: number / total,
      semanticsLabel: SurveyStrings.progress(number, total),
    );
  }
}
