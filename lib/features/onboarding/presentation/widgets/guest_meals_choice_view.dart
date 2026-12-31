import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meals_to_keep_field.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/onboarding_question.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';

/// Asks what to keep when both the account and this phone have meals. The other
/// side is removed, together with its name and picture.
class GuestMealsChoiceView extends ConsumerStatefulWidget {
  const GuestMealsChoiceView({super.key});

  @override
  ConsumerState<GuestMealsChoiceView> createState() =>
      _GuestMealsChoiceViewState();
}

class _GuestMealsChoiceViewState extends ConsumerState<GuestMealsChoiceView> {
  final _form = GlobalKey<FormState>();

  MealsToKeep? _keep;

  Future<void> _submit() async {
    final isValid = _form.validate();
    final keep = _keep;
    if (!isValid || keep == null) return;

    final meals = ref.read(guestMealsProvider.notifier);
    final profile = ref.read(profileSyncProvider.notifier);
    final picture = ref.read(pictureSyncProvider.notifier);
    if (!await confirmMealsToKeep(context, keep)) return;
    switch (keep) {
      case MealsToKeep.account:
        // Only for an account that has none.
        await profile.moveFromGuest(replaces: false);
        await picture.moveFromGuest(replaces: false);
        await meals.keepAccountMeals();
      case MealsToKeep.device:
        await meals.useGuestMeals();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.showErrorsOf(guestMealsProvider);
    final switchState = authStateForProvider(AuthSource.signOutButton);
    ref.showErrorsOf(switchState);
    final isLoading = ref.watch(guestMealsProvider).isLoading;
    final isSwitching = ref.watch(switchState).isLoading;

    return AppScaffold(
      layout: AppScaffoldLayout.scroll,
      body: FadeSlideIn(
        delay: Duration.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.xl,
          children: [
            const OnboardingQuestion(
              title: MealsStrings.keepTitle,
              message: MealsStrings.keepMessage,
            ),
            IgnorePointer(
              ignoring: isLoading || isSwitching,
              child: Form(
                key: _form,
                child: MealsToKeepField(
                  value: _keep,
                  onChanged: (keep) => setState(() => _keep = keep),
                ),
              ),
            ),
          ],
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          AppButton(
            label: OnboardingStrings.continueLabel,
            isLoading: isLoading,
            onPressed: isSwitching ? null : _submit,
          ),
          AppButton(
            label: MealsStrings.useDifferentAccount,
            variant: AppButtonVariant.text,
            isLoading: isSwitching,
            onPressed: isLoading
                ? null
                : () => ref
                      .read(authProvider.notifier)
                      .switchAccount(from: AuthSource.signOutButton),
          ),
        ],
      ),
    );
  }
}
