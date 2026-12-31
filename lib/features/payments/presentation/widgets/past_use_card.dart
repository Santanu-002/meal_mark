import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/payment_start.dart';

/// Shows what is left of an earlier payment, and the meals that used it up.
class PastUseCard extends StatelessWidget {
  const PastUseCard(this.start, {super.key});

  final PaymentStart start;

  static String _titleOf(Account account) => switch (account) {
    Account(unpricedMeals: > 0) => PaymentsStrings.needsPrice,
    Account(:final advance) when advance > 0 => PaymentsStrings.leftToday(
      advance,
    ),
    Account(:final totalUnpaid) when totalUnpaid > 0 =>
      PaymentsStrings.moreToPay(totalUnpaid),
    _ => PaymentsStrings.allUsed,
  };

  @override
  Widget build(BuildContext context) {
    final account = start.account;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          Text(_titleOf(account), style: context.textTheme.titleLarge),
          if (account.advance > 0 && account.totalUnpaid > 0)
            Text(PaymentsStrings.stillDue(account.totalUnpaid)),
          Text(
            PaymentsStrings.willBeMarked(
              start.pastMarks.length,
              MaterialLocalizations.of(context)
                  .formatShortMonthDay(start.setup.useFrom!),
            ),
          ),
        ],
      ),
    );
  }
}
