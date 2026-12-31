import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';

/// Asks what was paid before, with the fields of the chosen answer below.
class PaidFields extends StatelessWidget {
  const PaidFields({
    required this.vendorName,
    required this.setup,
    required this.today,
    required this.onChanged,
    super.key,
  });

  final String vendorName;
  final PaymentSetup setup;
  final DateTime today;
  final ValueChanged<PaymentSetup> onChanged;

  @override
  Widget build(BuildContext context) {
    final start = setup.countFrom == today
        ? null
        : MaterialLocalizations.of(context).formatShortDate(setup.countFrom);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        LabeledField(
          label: PaymentsStrings.paidQuestion(vendorName),
          child: AppOptionGroup(
            value: setup.paid,
            options: PaidAnswer.values,
            titleOf: PaymentsStrings.answerOf,
            messageOf: PaymentsStrings.answerHelpOf,
            requiredMessage: PaymentsStrings.answerRequired,
            onChanged: (paid) => onChanged(setup.copyWith(paid: paid)),
          ),
        ),
        if (setup.paid == PaidAnswer.paid) ...[
          AppMoneyField(
            key: const ValueKey(PaymentsStrings.paidAmount),
            label: PaymentsStrings.paidAmount,
            initialPaise: setup.paidPaise,
            onChanged: (paise) => onChanged(setup.copyWith(paidPaise: paise)),
          ),
          SideBySide(
            first: AppDateField(
              label: PaymentsStrings.paidOn,
              value: setup.paidOn,
              firstDate: today.monthAfter(-12),
              lastDate: today,
              validator: AppDateField.required,
              onChanged: (date) => onChanged(setup.copyWith(paidOn: date)),
            ),
            second: AppDateField(
              label: PaymentsStrings.useFrom,
              value: setup.useFrom,
              firstDate: today.monthAfter(-12),
              lastDate: today.monthAfter(12),
              validator: AppDateField.required,
              onChanged: (date) => onChanged(setup.copyWith(useFrom: date)),
            ),
          ),
        ],
        if (setup.asksWhatIsLeft)
          AppMoneyField(
            key: const ValueKey(PaymentsStrings.leftOn),
            label: PaymentsStrings.leftOn(start),
            initialPaise: setup.leftPaise,
            canBeZero: true,
            onChanged: (paise) => onChanged(setup.copyWith(leftPaise: paise)),
          ),
        if (setup.paid == PaidAnswer.owes)
          AppMoneyField(
            key: const ValueKey(PaymentsStrings.owedOn),
            label: PaymentsStrings.owedOn(start),
            initialPaise: setup.owedPaise,
            onChanged: (paise) => onChanged(setup.copyWith(owedPaise: paise)),
          ),
      ],
    );
  }
}
