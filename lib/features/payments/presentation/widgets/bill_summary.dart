import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/payments/constants/bills_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/bill.dart';
import 'package:meal_mark/features/payments/presentation/widgets/amount_row.dart';
import 'package:meal_mark/features/payments/presentation/widgets/date_range_text.dart';

/// How the balance before a bill became the one at its end.
class BillSummary extends StatelessWidget {
  const BillSummary(this.bill, {required this.isRunning, super.key});

  final Bill bill;
  final bool isRunning;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          MaterialLocalizations.of(context).formatRange(bill.dates),
          style: context.textTheme.titleMedium,
        ),
        if (bill.opening != 0)
          AmountRow(
            label: BillsStrings.before,
            amount: BillsStrings.balanceOf(bill.opening),
          ),
        AmountRow(
          label: MarkingStrings.mealsOf(bill.meals.length),
          amount: bill.meals.sumBy((line) => line.paise ?? 0).asRupees,
        ),
        for (final MapEntry(key: kind, value: paise)
            in bill.entryTotals.entries)
          AmountRow(
            label: PaymentsStrings.kindOf(kind),
            amount: paise.asRupees,
          ),
        if (bill.unpricedMeals > 0)
          Text(
            PaymentsStrings.unpriced(bill.unpricedMeals),
            style: TextStyle(color: context.colorScheme.error),
          ),
        const Divider(),
        AmountRow(
          label: isRunning ? BillsStrings.soFar : BillsStrings.atEnd,
          amount: BillsStrings.balanceOf(bill.closing),
        ),
      ],
    ),
  );
}
