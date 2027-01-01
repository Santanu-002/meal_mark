import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/presentation/widgets/amount_row.dart';
import 'package:meal_mark/features/payments/presentation/widgets/date_range_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/unpriced_text.dart';

/// What is due to a vendor, and what was paid ahead.
class AccountCard extends StatelessWidget {
  const AccountCard(this.account, {super.key});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final localizations = context.localizations;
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
                  Text(
                    due.asRupees,
                    style: context.textTheme.displaySmall?.copyWith(
                      color: context.colors.errorMessage.text,
                    ),
                  ),
                ],
              ),
            )
          else
            Text(
              PaymentsStrings.nothingDue,
              style: context.textTheme.headlineMedium,
            ),
          if (bill != null)
            AmountRow(
              label: PaymentsStrings.thisBill,
              detail: localizations.formatRange(bill),
              amount: account.billTotal.asRupees,
            ),
          if (advance > 0)
            AmountRow(
              label: PaymentsStrings.advanceLeft,
              amount: advance.asRupees,
              status: AppStatus.success,
            ),
          if (unpricedMeals > 0) UnpricedText(unpricedMeals),
        ],
      ),
    );
  }
}
