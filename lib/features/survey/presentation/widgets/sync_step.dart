import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether to keep the meals in the user's account, too. It reaches the
/// edges, for its switch.
class SyncStep extends ConsumerWidget {
  const SyncStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListView(
    children: [
      const SidePadding(
        child: SurveyQuestion(
          title: SurveyStrings.syncTitle,
          message: SurveyStrings.syncMessage,
        ),
      ),
      AppSwitchField(
        label: SurveyStrings.sync,
        help: SurveyStrings.syncHelp,
        value: ref.watch(surveyProvider.select((draft) => draft.syncs)),
        onChanged: (syncs) =>
            ref.read(surveyProvider.notifier).setSyncs(syncs: syncs),
      ),
    ],
  );
}
