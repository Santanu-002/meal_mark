import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/account_loading_progress.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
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
    final fraction =
        meals.progress?.toDouble() ?? const AccountOpeningProgress().fraction;
    final progress = AccountLoadingProgress(fraction);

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
