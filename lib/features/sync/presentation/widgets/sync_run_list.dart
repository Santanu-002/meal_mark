import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// What the latest syncs did, and why they failed.
class SyncRunList extends ConsumerWidget {
  const SyncRunList({super.key});

  static const _length = 10;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final runs = ref.watch(syncRunsProvider).value ?? const [];
    if (runs.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(SyncStrings.recent, style: context.textTheme.titleSmall),
        for (final (index, run) in runs.take(_length).indexed)
          _RunItem(run, isLatest: index == 0, key: ValueKey(run.id)),
      ],
    );
  }
}

class _RunItem extends ConsumerWidget {
  const _RunItem(this.run, {required this.isLatest, super.key});

  final SyncRun run;
  final bool isLatest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRunning = isLatest && ref.watch(syncWorkerProvider);
    final SyncRun(:error, :retryAt, :attempt) = run;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Text(
          error ??
              (run.finishedAt != null
                  ? SyncStrings.resultOf(run)
                  : isRunning
                  ? SyncStrings.syncing
                  : SyncStrings.wasStopped),
          style: context.textTheme.titleMedium?.copyWith(
            color: error == null ? null : context.colors.errorMessage.text,
          ),
        ),
        Text(
          [
            run.createdAt.formatMoment(context),
            SyncStrings.causeOf(run.cause),
            if (attempt > 1) SyncStrings.attempt(attempt),
            // An earlier one has been tried again already.
            if (retryAt != null && isLatest && !isRunning)
              SyncStrings.retryAt(retryAt.formatTime(context)),
          ].join(' · '),
          style: TextStyle(color: context.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
