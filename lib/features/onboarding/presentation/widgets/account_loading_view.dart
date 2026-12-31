import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/account_loading_progress.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/guest_meals_choice_view.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/sync/domain/entities/account_opening.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Waits for the profile and meals of someone who has just signed in, and
/// swaps in the conflict choice when both the account and device have meals.
class AccountLoadingView extends ConsumerStatefulWidget {
  const AccountLoadingView({super.key});

  @override
  ConsumerState<AccountLoadingView> createState() => _AccountLoadingViewState();
}

class _AccountLoadingViewState extends ConsumerState<AccountLoadingView> {
  var _wasConflict = false;

  @override
  Widget build(BuildContext context) {
    // What another account got does not count.
    final profile = ref.watch(profileSyncProvider).unwrapPrevious();
    final meals = ref.watch(accountOpenerProvider).unwrapPrevious();
    final needsProfile = ref.watch(needsProfileProvider);
    final isAuthBusy = ref.watch(authProvider).isLoading;
    final isReady = !needsProfile && !meals.isLoading && meals.hasValue;
    final hasConflict = ref.watch(hasGuestMealsProvider).value ?? false;

    if (isReady && hasConflict) {
      _wasConflict = true;
    } else if (!isAuthBusy) {
      _wasConflict = false;
    }

    // Keep the conflict choice on screen while switching accounts so the native
    // Google picker opens right over it with no flash to another screen.
    if ((isReady && hasConflict) || (_wasConflict && isAuthBusy)) {
      return const GuestMealsChoiceView();
    }

    final fraction =
        meals.progress?.toDouble() ?? const AccountOpeningProgress().fraction;
    final progress = AccountLoadingProgress(fraction);

    return AppScaffold(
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
