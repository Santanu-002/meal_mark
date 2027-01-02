import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_form.dart';

/// Adds a weekly menu of a vendor, or edits the one with [menuId].
class VendorMenuScreen extends ConsumerWidget {
  const VendorMenuScreen({
    required this.vendorId,
    required this.menuId,
    super.key,
  });

  final String? vendorId;

  /// The ID of its first price. Null adds one.
  final String? menuId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTerms = ref.watch(paymentTermsProvider);
    final allPrices = ref.watch(vendorPricesProvider);
    final ledgers = ref.watch(ledgersProvider);
    final meals = ref.watch(mealsProvider);

    return AsyncPage(
      title: MenuStrings.title,
      value: [allTerms, allPrices, ledgers, meals].whenAllLoaded(
        () => allTerms.requireValue.firstOrNullWhere(
          (terms) => terms.vendorId == vendorId,
        ),
      ),
      onRetry: () => reloadAccounts(ref),
      builder: (terms) {
        if (terms == null) return const NotFoundPage();
        final prices = allPrices.requireValue.where(
          (price) => price.vendorId == vendorId,
        );
        final menus = prices.menus;
        return MenuForm(
          change: PriceChange(
            terms,
            prices: prices,
            today: ref.watch(todayProvider),
            old:
                menus.firstOrNullWhere((menu) => menu.first.id == menuId) ??
                const [],
            ledger: ledgers.requireValue[vendorId],
          ),
          last: menus.firstOrNull ?? const [],
          meals: meals.requireValue,
          onSaved: ref.read(priceProvider.notifier).save,
        );
      },
    );
  }
}
