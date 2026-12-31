import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/domain/entities/user_session.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/auth/presentation/widgets/guest_sign_in_button.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_frequency.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_status.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_run_list.dart';
import 'package:meal_mark/features/sync/presentation/widgets/sync_status_card.dart';
import 'package:meal_mark/features/sync/presentation/widgets/turn_on_sync.dart';

/// Everything about sync in one place.
class SyncScreen extends ConsumerWidget {
  const SyncScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.showErrorsOf(syncSettingsProvider);

    return AppScaffold(
      title: SyncStrings.title,
      layout: AppScaffoldLayout.scroll,
      hasSidePadding: false,
      body: ref.watch(sessionProvider) is Guest
          ? const SidePadding(child: _GuestMessage())
          : AsyncView(
              value: ref.watch(syncStatusProvider),
              onRetry: () => ref.invalidate(syncStatusProvider),
              loading: const SidePadding(child: ListSkeleton()),
              builder: (status) => _Settings(status),
            ),
    );
  }
}

class _GuestMessage extends StatelessWidget {
  const _GuestMessage();

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.md,
    children: [Text(SyncStrings.signInMessage), GuestSignInButton()],
  );
}

class _Settings extends ConsumerWidget {
  const _Settings(this.status);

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
