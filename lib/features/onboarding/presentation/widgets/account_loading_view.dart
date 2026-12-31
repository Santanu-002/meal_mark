import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/constants/sync_strings.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Waits for the profile and meals of someone who has just signed in. The
/// router opens the home page or the survey once they are there.
class AccountLoadingView extends ConsumerWidget {
  const AccountLoadingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // What another account got does not count.
    final profile = ref.watch(profileSyncProvider).unwrapPrevious();
    final meals = ref.watch(accountOpenerProvider).unwrapPrevious();
    final needsProfile = ref.watch(needsProfileProvider);
    final progress = _Progress(meals.progress?.toDouble());

    return AppScaffold(
      actions: const [SignOutButton()],
      body: AsyncView(
        value: needsProfile && profile.hasError ? profile : meals,
        onRetry: () {
          if (profile.hasError) ref.invalidate(profileSyncProvider);
          if (meals.hasError) ref.invalidate(accountOpenerProvider);
        },
        loading: progress,
        builder: (_) => progress,
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress(this.value);

  /// From 0 to 1, or null until the account turns out to have meals.
  final double? value;

  @override
  Widget build(BuildContext context) {
    final title = value == null ? SyncStrings.opening : SyncStrings.restoring;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          const RoundIcon(Icons.cloud_download_rounded),
          Text(
            title,
            style: context.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          LinearProgressIndicator(
            value: value,
            borderRadius: AppRadius.sm,
            semanticsLabel: title,
          ),
          Text(
            SyncStrings.openingHelp,
            style: TextStyle(color: context.colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
