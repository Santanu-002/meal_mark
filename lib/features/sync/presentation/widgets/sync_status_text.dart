import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/async_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// When the account was last synced, or why it is not.
class SyncStatusText extends ConsumerWidget {
  const SyncStatusText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(syncStatusProvider);
    final status = loaded.value;
    // One that is tried again by itself is not worth a word.
    final error = ref.watch(
      syncRunsProvider.select(
        (runs) => switch (runs.value?.firstOrNull) {
          SyncRun(:final error, retryAt: null) => error,
          _ => null,
        },
      ),
    );

    return LoadingText(
      loaded.isFirstLoad
          ? null
          : status == null || !status.isOn
          ? SyncStrings.isOff
          : ref.watch(syncWorkerProvider)
          ? SyncStrings.syncing
          : error ??
                switch (status.syncedAt) {
                  null => SyncStrings.notSyncedYet,
                  final syncedAt => SyncStrings.lastSynced(
                    syncedAt.formatMoment(context, isInSentence: true),
                  ),
                },
    );
  }
}
