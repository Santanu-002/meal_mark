import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync_button.dart';

/// Offers sync without leaving the current screen. Closes once it is on.
class SyncOfferSheet extends ConsumerWidget {
  const SyncOfferSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      syncStatusProvider.select((status) => status.value?.isOn ?? false),
      (_, isOn) {
        if (isOn) context.navigator.pop();
      },
    );

    return const AppSheet(
      title: SyncStrings.offerTitle,
      subtitle: SyncStrings.offerMessage,
      children: [TurnOnSyncButton(isInSheet: true)],
    );
  }
}
