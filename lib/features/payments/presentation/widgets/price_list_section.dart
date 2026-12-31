import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/date_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/price_list.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/menu_strings.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/presentation/providers/payments_providers.dart';
import 'package:meal_mark/features/payments/presentation/widgets/menu_sheet.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_effect_text.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_sheet.dart';

/// What a plate from a vendor costs since when, and their weekly menus.
class PriceListSection extends ConsumerWidget {
  const PriceListSection(this.terms, {super.key});

  final PaymentTerms terms;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(priceProvider);
    final vendorId = terms.vendorId;
    final localizations = MaterialLocalizations.of(context);
    final meals = ref.watch(mealsProvider).value ?? const [];
    final [
      menuPrices,
      prices,
    ] = (ref.watch(vendorPricesProvider).value ?? const <VendorPrice>[])
        .where((price) => price.vendorId == vendorId)
        .partition((price) => price.isOnMenu);
    final menus = menuPrices
        .groupBy((price) => (price.mealId, price.startsOn))
        .values
        .toList();
    final notifier = ref.read(priceProvider.notifier);

    /// Opens a menu, or a price, to put another in place of [old].
    void open({required bool isMenu, List<VendorPrice> old = const []}) {
      void save(List<VendorPrice> added) => notifier.save(added, removed: old);
      final others = [...prices, ...menuPrices].except(old);
      PricePreview previewOf(List<VendorPrice> added) => (
        effect: ref
            .read(ledgersProvider)
            .value?[vendorId]
            ?.effectOf(PriceList(others.changed(added: added))),
        replacesOther: others.any((price) => added.any(price.replaces)),
      );
      final today = ref.read(todayProvider);
      final yearAgo = today.monthAfter(-12);
      final start = old.firstOrNull?.startsOn ?? yearAgo;
      final earliest = (start.isBefore(yearAgo) ? start : yearAgo).orLater(
        terms.fixedFrom,
      );
      showAppSheet(
        context,
        isMenu
            ? MenuSheet(
                vendorId: vendorId,
                menu: old,
                last: menus.firstOrNull ?? const [],
                meals: meals,
                today: today,
                earliest: earliest,
                previewOf: previewOf,
                onSaved: save,
                onRemoved: () => notifier.remove(old),
              )
            : PriceSheet(
                vendorId: vendorId,
                price: old.firstOrNull,
                meals: meals,
                today: today,
                earliest: earliest,
                previewOf: previewOf,
                onSaved: (price) => save([price]),
                onRemoved: () => notifier.remove(old),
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
                onTap: () => open(isMenu: false, old: [price]),
              ),
            AppButton(
              label: PaymentsStrings.addPrice,
              variant: AppButtonVariant.tonal,
              icon: const Icon(Icons.add_rounded),
              onPressed: () => open(isMenu: false),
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
                leading: const Icon(Icons.restaurant_menu_rounded),
                title: mealOf(menu.first),
                subtitle: Text(
                  detailsOf(PaymentsStrings.daysOf(menu.length), menu.first),
                ),
                onTap: () => open(isMenu: true, old: menu),
              ),
            AppButton(
              label: MenuStrings.add,
              variant: AppButtonVariant.tonal,
              icon: const Icon(Icons.add_rounded),
              onPressed: () => open(isMenu: true),
            ),
          ],
        ),
      ],
    );
  }
}
