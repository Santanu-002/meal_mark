import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// Goes to the question before, or from the first to the welcome page, for
/// those who want to sign in after all, or with another account.
class SurveyBackButton extends ConsumerWidget {
  const SurveyBackButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = authStateForProvider(AuthSource.survey);
    ref.showErrorsOf(authState);
    final isFirst = ref.watch(
      surveyProvider.select((draft) => draft.isFirstStep),
    );

    return AppButton(
      label: SurveyStrings.back,
      variant: AppButtonVariant.tonal,
      isLoading: ref.watch(authState).isLoading,
      onPressed: () => isFirst
          ? ref.read(authProvider.notifier).startOver(from: AuthSource.survey)
          : ref.read(surveyProvider.notifier).move(-1),
    );
  }
}
