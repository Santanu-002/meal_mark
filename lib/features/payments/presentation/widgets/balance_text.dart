import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';

/// Such as `₹280 due · ₹2,920 paid ahead`, each in its own color. What is on
/// the running bill has none, as it is not due yet.
class BalanceText extends StatelessWidget {
  const BalanceText(this.account, {super.key});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final Account(:due, :dueLater, :advance, :unpricedMeals) = account;
    final parts = <(String, AppStatus?)>[
      if (due > 0) (PaymentsStrings.dueOf(due), AppStatus.error),
      if (dueLater > 0) (PaymentsStrings.onThisBill(dueLater), null),
      if (advance > 0) (PaymentsStrings.aheadOf(advance), AppStatus.success),
      if (unpricedMeals > 0)
        (PaymentsStrings.withoutPrice(unpricedMeals), null),
      if (account.isSettled) (PaymentsStrings.nothingDue, null),
    ];

    return Text.rich(
      TextSpan(
        children: [
          for (final (index, (text, status)) in parts.indexed) ...[
            if (index > 0) const TextSpan(text: ' · '),
            TextSpan(
              text: text,
              style: TextStyle(color: status?.colorsOf(context.colors).text),
            ),
          ],
        ],
      ),
    );
  }
}
