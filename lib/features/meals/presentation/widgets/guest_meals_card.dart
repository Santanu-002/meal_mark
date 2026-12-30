import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Asks which meals to use, when both the guest and the account have some.
class GuestMealsCard extends ConsumerWidget {
  const GuestMealsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(guestMealsProvider);
    final isLoading = ref.watch(guestMealsProvider).isLoading;
    final notifier = ref.read(guestMealsProvider.notifier);

    Future<void> confirm(
      String label,
      String message,
      Future<void> Function() choose,
    ) async {
      final isConfirmed = await showConfirmDialog(
        context,
        title: MealsStrings.chooseMealsTitle,
        message: message,
        confirmLabel: label,
      );
      if (isConfirmed) await choose();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            Text(
              MealsStrings.guestMealsTitle,
              style: context.textTheme.titleMedium,
            ),
            const Text(MealsStrings.guestMealsMessage),
            AppButton(
              label: MealsStrings.keepAccountMeals,
              variant: AppButtonVariant.tonal,
              isLoading: isLoading,
              onPressed: () => confirm(
                MealsStrings.keepAccountMeals,
                MealsStrings.keepAccountMealsMessage,
                notifier.keepAccountMeals,
              ),
            ),
            AppButton(
              label: MealsStrings.useGuestMeals,
              variant: AppButtonVariant.text,
              onPressed: isLoading
                  ? null
                  : () => confirm(
                      MealsStrings.useGuestMeals,
                      MealsStrings.useGuestMealsMessage,
                      notifier.useGuestMeals,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
