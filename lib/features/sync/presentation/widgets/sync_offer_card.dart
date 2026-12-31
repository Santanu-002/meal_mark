import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync.dart';

/// Offers sync to those who finished the survey before it asked.
class SyncOfferCard extends ConsumerWidget {
  const SyncOfferCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(syncSettingsProvider);
    final isLoading = ref.watch(syncSettingsProvider).isLoading;

    return AppMessageCard(
      title: SyncStrings.offerTitle,
      message: SyncStrings.offerMessage,
      actions: [
        AppButton(
          label: SyncStrings.turnOn,
          variant: AppButtonVariant.tonal,
          isLoading: isLoading,
          onPressed: () => turnOnSync(context, ref),
        ),
        AppButton(
          label: SyncStrings.notNow,
          variant: AppButtonVariant.text,
          onPressed: isLoading
              ? null
              : () => ref
                    .read(syncSettingsProvider.notifier)
                    .saveAnswer(syncs: false),
        ),
      ],
    );
  }
}
