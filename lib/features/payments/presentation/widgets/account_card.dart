import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';

/// What is due to a vendor, and what was paid ahead.
class AccountCard extends StatelessWidget {
  const AccountCard(this.account, {super.key});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final Account(:due, :advance, :bill, :unpricedMeals) = account;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          if (due > 0)
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sm,
                children: [
                  const Text(PaymentsStrings.due),
                  Text(due.asRupees, style: context.textTheme.displaySmall),
                ],
              ),
            )
          else
            Text(
              PaymentsStrings.nothingDue,
              style: context.textTheme.headlineMedium,
            ),
          if (bill != null)
            _AmountRow(
              label: PaymentsStrings.thisBill,
              detail:
                  '${localizations.formatShortMonthDay(bill.from)} – '
                  '${localizations.formatShortMonthDay(bill.to)}',
              paise: account.billTotal,
            ),
          if (advance > 0)
            _AmountRow(label: PaymentsStrings.paidAhead, paise: advance),
          if (unpricedMeals > 0)
            Text(
              PaymentsStrings.unpriced(unpricedMeals),
              style: TextStyle(color: context.colorScheme.error),
            ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({required this.label, required this.paise, this.detail});

  final String label;
  final String? detail;
  final int paise;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(child: Text([label, ?detail].join('\n'))),
        Text(paise.asRupees, style: context.textTheme.titleMedium),
      ],
    ),
  );
}
