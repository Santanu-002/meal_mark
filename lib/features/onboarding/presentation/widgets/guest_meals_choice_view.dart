import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/onboarding_question.dart';

/// Asks what to keep when both the account and this phone have meals. The other
/// side is removed.
class GuestMealsChoiceView extends ConsumerStatefulWidget {
  const GuestMealsChoiceView({super.key});

  @override
  ConsumerState<GuestMealsChoiceView> createState() =>
      _GuestMealsChoiceViewState();
}

class _GuestMealsChoiceViewState extends ConsumerState<GuestMealsChoiceView> {
  final _form = GlobalKey<FormState>();

  /// Null until the user chooses. Neither is suggested, as the other is lost.
  bool? _usesBackup;

  Future<void> _useBackup() async {
    final meals = ref.read(guestMealsProvider.notifier);
    final isConfirmed = await showConfirmDialog(
      context,
      title: MealsStrings.keepAccountMealsTitle,
      message: MealsStrings.keepAccountMealsMessage,
      confirmLabel: MealsStrings.replace,
    );
    if (isConfirmed) await meals.keepAccountMeals();
  }

  Future<void> _replaceBackup() async {
    final meals = ref.read(guestMealsProvider.notifier);
    final isConfirmed = await showConfirmDialog(
      context,
      title: MealsStrings.useGuestMealsTitle,
      message: MealsStrings.useGuestMealsMessage,
      confirmLabel: MealsStrings.replace,
    );
    if (isConfirmed) await meals.useGuestMeals();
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
              title: MealsStrings.guestMealsTitle,
              message: MealsStrings.guestMealsMessage,
            ),
            IgnorePointer(
              ignoring: isLoading || isSwitching,
              child: Form(
                key: _form,
                child: AppOptionGroup(
                  value: _usesBackup,
                  options: const [true, false],
                  titleOf: (usesBackup) => usesBackup
                      ? MealsStrings.keepAccountMeals
                      : MealsStrings.useGuestMeals,
                  messageOf: (usesBackup) => usesBackup
                      ? MealsStrings.keepAccountMealsHelp
                      : MealsStrings.useGuestMealsHelp,
                  requiredMessage: MealsStrings.guestMealsRequired,
                  onChanged: (usesBackup) =>
                      setState(() => _usesBackup = usesBackup),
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
            onPressed: isSwitching
                ? null
                : () {
                    if (!_form.validate()) return;
                    (_usesBackup ?? false) ? _useBackup() : _replaceBackup();
                  },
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
