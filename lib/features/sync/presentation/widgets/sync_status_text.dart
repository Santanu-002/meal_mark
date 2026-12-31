import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// When the account was last synced, or that it is not.
class SyncStatusText extends ConsumerWidget {
  const SyncStatusText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(syncStatusProvider);
    final status = loaded.value;

    return LoadingText(
      loaded.isFirstLoad
          ? null
          : status == null || !status.isOn
          ? SyncStrings.isOff
          : ref.watch(syncWorkerProvider)
          ? SyncStrings.syncing
          : switch (status.syncedAt) {
              null => SyncStrings.notSyncedYet,
              final syncedAt => SyncStrings.lastSynced(
                syncedAt.formatMoment(context, isInSentence: true),
              ),
            },
    );
  }
}
