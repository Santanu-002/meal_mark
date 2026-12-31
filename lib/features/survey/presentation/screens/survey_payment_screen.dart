import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/presentation/widgets/payment_form.dart';
import 'package:meal_mark/features/survey/presentation/providers/survey_providers.dart';

/// Asks how the vendor with [vendorId] is paid, for the survey's answers.
class SurveyPaymentScreen extends ConsumerWidget {
  const SurveyPaymentScreen({required this.vendorId, super.key});

  final String? vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(surveyProvider);
    final survey = ref.read(surveyProvider.notifier);
    final today = ref.watch(todayProvider);
    final vendor = draft.vendors.firstOrNullWhere(
      (vendor) => vendor.id == vendorId,
    );
    if (vendor == null) return const AppScaffold(body: SizedBox.shrink());

    final setups = draft.payments.associateBy((setup) => setup.vendorId);
    final setup = setups[vendor.id];
    return PaymentForm(
      vendorName: vendor.name,
      today: today,
      setup: setup ?? PaymentSetup.usual(vendor.id, today),
      others: {
        for (final other in draft.vendors)
          if (setups[other.id] case final setup? when other.id != vendor.id)
            other.name: setup,
      },
      meals: [for (final meal in draft.meals) meal.copyWith(startsOn: today)],
      rules: draft.rules,
      onSaved: (start) => survey.savePayment(start.setup),
      removeTitle: PaymentsStrings.removeSetupTitle,
      removeMessage: PaymentsStrings.removeSetupMessage,
      onRemoved: setup == null ? null : () => survey.removePayment(vendor.id),
    );
  }
}
