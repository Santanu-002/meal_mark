import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_run_item.dart';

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
          SyncRunItem(run, isLatest: index == 0, key: ValueKey(run.id)),
      ],
    );
  }
}
