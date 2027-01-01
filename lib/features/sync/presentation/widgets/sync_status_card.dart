import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_text.dart';

/// Whether everything is on the server, with a button to sync it all at once.
class SyncStatusCard extends ConsumerWidget {
  const SyncStatusCard(this.status, {super.key});

  final SyncStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SyncStatus(:waiting, :refused, :syncedAt) = status;
    final isSynced = waiting == 0 && syncedAt != null;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              RoundIcon(
                isSynced
                    ? AppIcons.synced
                    : refused > 0
                    ? AppIcons.syncFailed
                    : AppIcons.syncWaiting,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isSynced
                          ? SyncStrings.everythingIsSynced
                          : refused > 0
                          ? SyncStrings.refused(refused)
                          : SyncStrings.waiting(waiting),
                      style: context.textTheme.titleMedium,
                    ),
                    const SyncStatusText(),
                  ],
                ),
              ),
            ],
          ),
          AppButton(
            label: SyncStrings.syncNow,
            isLoading:
                ref.watch(syncWorkerProvider) ||
                ref.watch(syncSettingsProvider).isLoading,
            onPressed: ref.read(syncSettingsProvider.notifier).syncNow,
          ),
        ],
      ),
    );
  }
}
