import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_sheet.dart';

/// What a plate from a vendor costs since when, and their weekly menus.
class PriceListSection extends ConsumerWidget {
  const PriceListSection(this.terms, {required this.onOpenMenu, super.key});

  final PaymentTerms terms;

  /// Opens the menu with this ID, which is that of its first price, or a new one.
  final ValueChanged<String?> onOpenMenu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(priceProvider);
    final vendorId = terms.vendorId;
    final localizations = context.localizations;
    final meals = ref.watch(mealsProvider).value ?? const [];
    final all = (ref.watch(vendorPricesProvider).value ?? const <VendorPrice>[])
        .where((price) => price.vendorId == vendorId);
    final prices = all.whereNot((price) => price.isOnMenu);
    final menus = all.menus;
    final notifier = ref.read(priceProvider.notifier);

    /// Opens a price, to put another in place of [old].
    void open([VendorPrice? old]) {
      final change = PriceChange(
        terms,
        prices: all,
        today: ref.read(todayProvider),
        old: [?old],
        ledger: ref.read(ledgersProvider).value?[vendorId],
      );
      showAppSheet(
        context,
        PriceSheet(
          change: change,
          meals: meals,
          onSaved: (price) => notifier.save([price], removed: change.old),
          onRemoved: () => notifier.remove(change.old),
        ),
      );
    }

    String mealOf(VendorPrice price) =>
        meals.firstOrNullWhere((meal) => meal.id == price.mealId)?.name ??
        PaymentsStrings.allMeals;
    String detailsOf(String start, VendorPrice price) => [
      start,
      PaymentsStrings.from(localizations.formatShortDate(price.startsOn)),
      if (price.endsOn case final date?)
        MenuStrings.until(localizations.formatShortDate(date)),
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            Text(PaymentsStrings.prices, style: context.textTheme.titleLarge),
            if (prices.isEmpty && menus.isEmpty)
              const Text(PaymentsStrings.noPrices),
            if (menus.isNotEmpty) const Text(MenuStrings.comesFirst),
            for (final price in prices)
              AppCardTile(
                key: ValueKey(price.id),
                title: MealsStrings.perPlate(price.pricePaise),
                subtitle: Text(detailsOf(mealOf(price), price)),
                onTap: () => open(price),
              ),
            AppButton(
              label: PaymentsStrings.addPrice,
              variant: AppButtonVariant.tonal,
              icon: const Icon(AppIcons.add),
              onPressed: open,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            Text(MenuStrings.title, style: context.textTheme.titleLarge),
            if (menus.isEmpty) const Text(MenuStrings.none),
            for (final menu in menus)
              AppCardTile(
                key: ValueKey(menu.first.id),
                leading: const Icon(AppIcons.menu),
                title: mealOf(menu.first),
                subtitle: Text(
                  detailsOf(PaymentsStrings.daysOf(menu.length), menu.first),
                ),
                onTap: () => onOpenMenu(menu.first.id),
              ),
            AppButton(
              label: MenuStrings.add,
              variant: AppButtonVariant.tonal,
              icon: const Icon(AppIcons.add),
              onPressed: () => onOpenMenu(null),
            ),
          ],
        ),
      ],
    );
  }
}
