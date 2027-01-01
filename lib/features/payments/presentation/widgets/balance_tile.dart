import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/presentation/widgets/vendor_tile.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/presentation/widgets/tile_amount.dart';

/// Where the user stands with a vendor. The amount that matters most is large,
/// and in the color of what it means. The others are in the text.
class BalanceTile extends StatelessWidget {
  const BalanceTile(
    this.vendor,
    this.account, {
    required this.onTap,
    super.key,
  });

  final Vendor vendor;
  final Account account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Account(:due, :advance, :dueLater, :unpricedMeals) = account;
    final amounts = [
      if (due > 0)
        (
          paise: due,
          label: PaymentsStrings.due,
          text: PaymentsStrings.dueOf(due),
          status: AppStatus.error,
        ),
      if (advance > 0)
        (
          paise: advance,
          label: PaymentsStrings.advanceLeft,
          text: PaymentsStrings.advanceOf(advance),
          status: AppStatus.success,
        ),
      if (dueLater > 0)
        (
          paise: dueLater,
          label: PaymentsStrings.notDueYet,
          text: PaymentsStrings.laterOf(dueLater),
          status: null,
        ),
    ];
    final main = amounts.firstOrNull;

    return VendorTile(
      vendor,
      subtitle: [
        ?main?.label,
        for (final amount in amounts.skip(1)) amount.text,
        if (unpricedMeals > 0) PaymentsStrings.withoutPrice(unpricedMeals),
        if (account.isSettled) PaymentsStrings.nothingDue,
      ].join(' · '),
      trailing: main == null
          ? const SizedBox.shrink()
          : TileAmount(
              main.paise.asRupees,
              style: context.textTheme.titleLarge?.copyWith(
                color: main.status?.colorsOf(context.colors).text,
              ),
            ),
      onTap: onTap,
    );
  }
}
