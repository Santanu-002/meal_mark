import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';

/// Offers automatic marking to those who set up their meals before it existed.
class MarkingOfferCard extends ConsumerWidget {
  const MarkingOfferCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(mealSettingsProvider);
    ref.showErrorsOf(mealEditorProvider);

    return AppMessageCard(
      title: MarkingStrings.offerTitle,
      message: MarkingStrings.offerMessage,
      actions: [
        AppButton(
          label: MarkingStrings.markAutomatically,
          variant: AppButtonVariant.tonal,
          isLoading: ref.watch(mealEditorProvider).isLoading,
          onPressed: () => ref
              .read(mealEditorProvider.notifier)
              .markAll(
                Marking.usualOf(ref.read(activeMealsProvider))
                    .copyWith(isAutomatic: true),
              ),
        ),
        AppButton(
          label: MarkingStrings.keepByHand,
          variant: AppButtonVariant.text,
          onPressed: () => ref
              .read(mealSettingsProvider.notifier)
              .save(settings.copyWith(hasChosenMarking: true)),
        ),
      ],
    );
  }
}
