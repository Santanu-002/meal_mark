import 'package:dartx/dartx.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';
import 'package:meal_mark/features/payments/presentation/widgets/price_sheet.dart';

/// What a plate from a vendor costs since when, with a button to add a price.
class PriceListSection extends ConsumerWidget {
  const PriceListSection({required this.vendorId, super.key});

  final String vendorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(priceProvider);
    final localizations = MaterialLocalizations.of(context);
    final meals = ref.watch(mealsProvider).value ?? const [];
    final prices = [
      for (final price
          in ref.watch(vendorPricesProvider).value ?? const <VendorPrice>[])
        if (price.vendorId == vendorId) price,
    ];
    final notifier = ref.read(priceProvider.notifier);
    void open([VendorPrice? price]) => showAppSheet(
      context,
      PriceSheet(
        vendorId: vendorId,
        price: price,
        meals: meals,
        today: ref.read(todayProvider),
        onSaved: notifier.save,
        onRemoved: (price) => notifier.remove(price.id),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(PaymentsStrings.prices, style: context.textTheme.titleLarge),
        if (prices.isEmpty) const Text(PaymentsStrings.noPrices),
        for (final price in prices)
          AppCardTile(
            key: ValueKey(price.id),
            title: MealsStrings.perPlate(price.pricePaise),
            subtitle: Text(
              [
                meals
                        .firstOrNullWhere((meal) => meal.id == price.mealId)
                        ?.name ??
                    PaymentsStrings.allMeals,
                PaymentsStrings.from(
                  localizations.formatShortDate(price.startsOn),
                ),
              ].join(' · '),
            ),
            onTap: () => open(price),
          ),
        AppButton(
          label: PaymentsStrings.addPrice,
          variant: AppButtonVariant.tonal,
          icon: const Icon(Icons.add_rounded),
          onPressed: open,
        ),
      ],
    );
  }
}
