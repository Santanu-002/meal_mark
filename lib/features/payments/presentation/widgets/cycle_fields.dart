import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';

/// Asks how often bills come, and when they start.
class CycleFields extends StatelessWidget {
  const CycleFields({
    required this.setup,
    required this.today,
    required this.onChanged,
    super.key,
  });

  final PaymentSetup setup;
  final DateTime today;
  final ValueChanged<PaymentSetup> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [
      AppDropdown(
        label: PaymentsStrings.cycle,
        value: setup.cycle,
        options: [
          for (final cycle in BillCycle.values)
            // A fixed amount is for a bill, so there has to be one.
            if (cycle != BillCycle.none || !setup.isFixed) cycle,
        ],
        labelOf: PaymentsStrings.cycleOf,
        onChanged: (cycle) => onChanged(setup.withCycle(cycle, today)),
      ),
      if (setup.cycle == BillCycle.everyDays)
        AppDropdown(
          label: PaymentsStrings.cycleDays,
          value: setup.cycleDays,
          options: PaymentTerms.cycleDayOptions,
          labelOf: PaymentsStrings.daysOf,
          onChanged: (days) => onChanged(setup.copyWith(cycleDays: days)),
        ),
      if (setup.cycle != BillCycle.twiceAMonth && setup.cycle != BillCycle.none)
        AppDateField(
          label: PaymentsStrings.billFrom,
          value: setup.billFrom,
          firstDate: today.monthAfter(-PaymentSetup.maxMonths),
          lastDate: today.monthAfter(PaymentSetup.maxMonths),
          onChanged: (date) => onChanged(setup.copyWith(billFrom: date)),
        ),
    ],
  );
}
