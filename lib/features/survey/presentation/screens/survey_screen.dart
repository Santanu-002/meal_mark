import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meals_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/vendors_step.dart';

/// Sets up the user's meals, one question at a time.
class SurveyScreen extends ConsumerWidget {
  const SurveyScreen({required this.onOpenVendor, super.key});

  /// Null adds one.
  final ValueChanged<Vendor?> onOpenVendor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(mealEditorProvider);
    final step = ref.watch(surveyProvider.select((draft) => draft.step));
    final survey = ref.read(surveyProvider.notifier);
    void goBack() => survey.goTo(SurveyStep.values[step.index - 1]);
    final isFirst = step.index == 0;

    return PopScope(
      canPop: isFirst,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) goBack();
      },
      child: AppScaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            _Progress(step),
            Expanded(
              child: FadeSlideIn(
                key: ValueKey(step),
                delay: Duration.zero,
                child: switch (step) {
                  SurveyStep.meals => const MealsStep(),
                  SurveyStep.vendors => VendorsStep(onOpenVendor: onOpenVendor),
                },
              ),
            ),
            AppButtonRow(
              secondary: isFirst
                  ? null
                  : AppButton(
                      label: SurveyStrings.back,
                      variant: AppButtonVariant.tonal,
                      onPressed: goBack,
                    ),
              primary: const _NextButton(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress(this.step);

  final SurveyStep step;

  @override
  Widget build(BuildContext context) {
    final number = step.index + 1;
    final total = SurveyStep.values.length;

    return LinearProgressIndicator(
      value: number / total,
      borderRadius: AppRadius.sm,
      semanticsLabel: SurveyStrings.progress(number, total),
    );
  }
}

class _NextButton extends ConsumerWidget {
  const _NextButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return switch (draft.step) {
      SurveyStep.meals => AppButton(
        label: SurveyStrings.continueLabel,
        onPressed: () => draft.meals.isEmpty
            ? context.showSnackBar(
                SurveyStrings.mealsRequired,
                type: AppStatus.warning,
              )
            : survey.goTo(SurveyStep.vendors),
      ),
      SurveyStep.vendors => AppButton(
        label: draft.vendors.isEmpty
            ? SurveyStrings.skip
            : SurveyStrings.finish,
        isLoading: ref.watch(mealEditorProvider).isLoading,
        onPressed: survey.finish,
      ),
    };
  }
}
