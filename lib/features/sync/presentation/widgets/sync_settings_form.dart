import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_run_list.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_card.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync.dart';

/// Turns sync on or off, and shows how it goes.
class SyncSettingsForm extends ConsumerWidget {
  const SyncSettingsForm(this.status, {super.key});

  /// Null if the user was never asked.
  final SyncStatus? status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = this.status;
    final settings = ref.read(syncSettingsProvider.notifier);
    final isLoading = ref.watch(syncSettingsProvider).isLoading;
    final frequency = status?.frequency ?? SyncFrequency.everyChange;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        if (status != null && status.isOn)
          SidePadding(child: SyncStatusCard(status)),
        AppSwitchField(
          label: SyncStrings.sync,
          help: SyncStrings.syncHelp,
          value: status?.isOn ?? false,
          onChanged: isLoading
              ? null
              : (isOn) => isOn
                    ? turnOnSync(context, ref)
                    : settings.turnOff(frequency),
        ),
        if (status != null && status.isOn) ...[
          SidePadding(
            child: AppDropdown(
              label: SyncStrings.frequency,
              value: frequency,
              options: SyncFrequency.values,
              labelOf: SyncStrings.frequencyOf,
              onChanged: settings.setFrequency,
            ),
          ),
          const SidePadding(child: SyncRunList()),
        ],
      ],
    );
  }
}
