import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/payments/constants/payments_strings.dart';

/// Offers to track payments to those who set up their meals before it existed.
class PaymentsOfferCard extends ConsumerWidget {
  const PaymentsOfferCard({required this.onSetUp, super.key});

  final VoidCallback onSetUp;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppMessageCard(
    title: PaymentsStrings.offerTitle,
    message: PaymentsStrings.offerMessage,
    actions: [
      AppButton(
        label: PaymentsStrings.setUp,
        variant: AppButtonVariant.tonal,
        onPressed: onSetUp,
      ),
      AppButton(
        label: PaymentsStrings.justMeals,
        variant: AppButtonVariant.text,
        onPressed: () {
          final settings = ref.read(mealSettingsProvider);
          ref
              .read(mealSettingsProvider.notifier)
              .save(settings.copyWith(hasChosenPayments: true));
        },
      ),
    ],
  );
}
