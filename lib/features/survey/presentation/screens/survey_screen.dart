import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/days_off_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/marking_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meals_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/name_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/payments_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_next_button.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_progress.dart';
import 'package:meal_mark/features/survey/presentation/widgets/sync_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/vendors_step.dart';

/// Sets up the user's meals, one question at a time.
class SurveyScreen extends ConsumerStatefulWidget {
  const SurveyScreen({
    required this.onOpenMeal,
    required this.onOpenVendor,
    required this.onOpenPayment,
    super.key,
  });

  /// Null adds one.
  final ValueChanged<Meal?> onOpenMeal;

  /// Null adds one.
  final ValueChanged<Vendor?> onOpenVendor;

  /// Asks how a vendor is paid.
  final ValueChanged<Vendor> onOpenPayment;

  @override
  ConsumerState<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends ConsumerState<SurveyScreen> {
  final _nameForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ref.showErrorsOf(mealEditorProvider);
    final step = ref.watch(surveyProvider.select((draft) => draft.step));
    final survey = ref.read(surveyProvider.notifier);
    void goBack() => survey.move(-1);
    final isFirst = ref.watch(
      surveyProvider.select((draft) => draft.isFirstStep),
    );

    return PopScope(
      canPop: isFirst,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) goBack();
      },
      child: AppScaffold(
        hasSidePadding: false,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            const SidePadding(child: SurveyProgress()),
            Expanded(
              child: FadeSlideIn(
                key: ValueKey(step),
                delay: Duration.zero,
                child: switch (step) {
                  SurveyStep.name => SidePadding(
                    child: NameStep(formKey: _nameForm),
                  ),
                  SurveyStep.marking => const MarkingStep(),
                  SurveyStep.meals => SidePadding(
                    child: MealsStep(onOpenMeal: widget.onOpenMeal),
                  ),
                  SurveyStep.vendors => SidePadding(
                    child: VendorsStep(onOpenVendor: widget.onOpenVendor),
                  ),
                  SurveyStep.payments => SidePadding(
                    child: PaymentsStep(onOpenPayment: widget.onOpenPayment),
                  ),
                  SurveyStep.daysOff => const SidePadding(child: DaysOffStep()),
                  SurveyStep.sync => const SyncStep(),
                },
              ),
            ),
            SidePadding(
              child: AppButtonRow(
                secondary: isFirst
                    ? null
                    : AppButton(
                        label: SurveyStrings.back,
                        variant: AppButtonVariant.tonal,
                        onPressed: goBack,
                      ),
                primary: SurveyNextButton(nameForm: _nameForm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
