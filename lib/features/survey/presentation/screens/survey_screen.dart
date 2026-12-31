import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/days_off_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/marking_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/meals_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/name_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/notify_sheet.dart';
import 'package:meal_mark/features/survey/presentation/widgets/payments_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/sync_step.dart';
import 'package:meal_mark/features/survey/presentation/widgets/vendors_step.dart';

/// Sets up the user's meals, one question at a time.
class SurveyScreen extends ConsumerStatefulWidget {
  const SurveyScreen({
    required this.onOpenVendor,
    required this.onOpenPayment,
    super.key,
  });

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
            const SidePadding(child: _Progress()),
            Expanded(
              child: FadeSlideIn(
                key: ValueKey(step),
                delay: Duration.zero,
                child: switch (step) {
                  SurveyStep.name => SidePadding(
                    child: NameStep(formKey: _nameForm),
                  ),
                  SurveyStep.marking => const MarkingStep(),
                  SurveyStep.meals => const SidePadding(child: MealsStep()),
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
                primary: _NextButton(nameForm: _nameForm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Progress extends ConsumerWidget {
  const _Progress();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final number = draft.steps.indexOf(draft.step) + 1;
    final total = draft.steps.length;

    return LinearProgressIndicator(
      value: number / total,
      borderRadius: AppRadius.sm,
      semanticsLabel: SurveyStrings.progress(number, total),
    );
  }
}

class _NextButton extends ConsumerWidget {
  const _NextButton({required this.nameForm});

  final GlobalKey<FormState> nameForm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);
    final isSkipped = switch (draft.step) {
      SurveyStep.vendors => draft.vendors.isEmpty,
      SurveyStep.payments => draft.tracksPayments && draft.payments.isEmpty,
      SurveyStep.daysOff => draft.rules.isEmpty,
      _ => false,
    };

    /// Goes on, whatever the user answers.
    Future<void> offerNotifications() async {
      final wantsIt = await showAppSheet<bool>(context, const NotifySheet());
      if (!context.mounted) return;
      if ((wantsIt ?? false) && await requestNotifications(context, ref)) {
        survey.setMarking(draft.marking.copyWith(notifies: true));
      }
      if (context.mounted) survey.move(1);
    }

    void next() {
      if (draft.step == SurveyStep.name) return nameForm.submit();
      if (draft.meals.isEmpty) {
        survey.goTo(SurveyStep.meals);
        context.showSnackBar(
          SurveyStrings.mealsRequired,
          type: AppStatus.warning,
        );
      } else if (draft.isLastStep) {
        survey.finish();
      } else if (draft.offersToNotify) {
        offerNotifications();
      } else {
        survey.move(1);
      }
    }

    return AppButton(
      label: draft.isLastStep
          ? SurveyStrings.finish
          : isSkipped
          ? SurveyStrings.skip
          : SurveyStrings.continueLabel,
      isLoading: ref.watch(mealEditorProvider).isLoading,
      onPressed: next,
    );
  }
}
