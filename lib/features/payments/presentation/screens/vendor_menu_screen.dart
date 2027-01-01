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
    final loaded = [
      allTerms,
      allPrices,
      ledgers,
      meals,
    ].whenAllLoaded(() => null);
    if (!loaded.hasValue) {
      return AppScaffold(
        title: MenuStrings.title,
        body: AsyncView(
          value: loaded,
          onRetry: () => reloadAccounts(ref),
          builder: (_) => const SizedBox.shrink(),
        ),
      );
    }

    final terms = allTerms.requireValue.firstOrNullWhere(
      (terms) => terms.vendorId == vendorId,
    );
    if (terms == null) return const AppScaffold(body: SizedBox.shrink());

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
  }
}
