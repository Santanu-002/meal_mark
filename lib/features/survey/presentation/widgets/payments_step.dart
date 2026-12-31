import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';
import 'package:meal_mark/features/payments/constants/payment_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';
import 'package:meal_mark/features/survey/presentation/widgets/survey_question.dart';

/// Asks whether to track payments, and how each vendor is paid.
class PaymentsStep extends ConsumerWidget {
  const PaymentsStep({required this.onOpenPayment, super.key});

  final ValueChanged<Vendor> onOpenPayment;

  static String _summaryOf(PaymentSetup? setup) => setup == null
      ? PaymentStrings.notSetUp
      : PaymentStrings.summaryOf(
          setup.charging,
          setup.pricePaise,
          setup.cycle,
          setup.cycleDays,
        );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);

    return ListView(
      children: [
        const SurveyQuestion(
          title: SurveyStrings.paymentsTitle,
          message: SurveyStrings.paymentsMessage,
        ),
        AppOptionGroup(
          value: draft.tracksPayments,
          options: const [true, false],
          titleOf: (isTracked) => isTracked
              ? SurveyStrings.trackPayments
              : PaymentStrings.justMeals,
          messageOf: (isTracked) => isTracked
              ? SurveyStrings.trackPaymentsHelp
              : SurveyStrings.justMealsHelp,
          onChanged: (isTracked) =>
              survey.setTracksPayments(tracksPayments: isTracked),
        ),
        if (draft.tracksPayments) ...[
          const SizedBox(height: AppSpacing.lg),
          LabeledField(
            label: PaymentStrings.howYouPay,
            child: Column(
              spacing: AppSpacing.sm,
              children: [
                for (final vendor in draft.vendors)
                  AppCardTile(
                    key: ValueKey(vendor.id),
                    leading: RoundIcon(
                      vendor.icon.data,
                      color: vendor.color.of(context),
                    ),
                    title: vendor.name,
                    subtitle: Text(
                      _summaryOf(
                        draft.payments.firstOrNullWhere(
                          (setup) => setup.vendorId == vendor.id,
                        ),
                      ),
                    ),
                    onTap: () => onOpenPayment(vendor),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
