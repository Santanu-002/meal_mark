import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// One sync in the log: how it ended, when, and why it started.
class SyncRunItem extends ConsumerWidget {
  const SyncRunItem(this.run, {required this.isLatest, super.key});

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
