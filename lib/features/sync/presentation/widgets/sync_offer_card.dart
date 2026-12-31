import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync.dart';

/// Offers sync to those who finished the survey before it asked.
class SyncOfferCard extends ConsumerWidget {
  const SyncOfferCard({this.onClose, super.key});

  /// Hides the offer for now when the close button is tapped.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(syncSettingsProvider);
    final isLoading = ref.watch(syncSettingsProvider).isLoading;

    return AppMessageCard(
      title: SyncStrings.offerTitle,
      message: SyncStrings.offerMessage,
      onClose: isLoading ? null : onClose,
      actions: [
        AppButton(
          label: SyncStrings.turnOn,
          isLoading: isLoading,
          onPressed: () => turnOnSync(context, ref),
        ),
      ],
    );
  }
}
