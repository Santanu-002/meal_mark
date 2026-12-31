import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/notification_permission_dialog.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/domain/entities/survey_draft.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/notify_sheet.dart';

/// Goes to the next question, or says what is missing. Saves everything after
/// the last.
class SurveyNextButton extends ConsumerWidget {
  const SurveyNextButton({required this.nameForm, super.key});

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
