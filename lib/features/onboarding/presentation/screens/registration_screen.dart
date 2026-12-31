import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/providers/auth_providers.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/account_loading_view.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/onboarding_question.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_form.dart';
import 'package:meal_mark/features/sync/presentation/providers/sync_providers.dart';

/// Asks for a name alone, from someone whose meals are set up already. Others
/// give it in the survey. Before that, an account's profile and meals have to
/// load.
class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen({super.key});

  @override
  ConsumerState<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final opened = ref.watch(accountOpenerProvider);
    final hasConflict = ref.watch(hasGuestMealsProvider).value ?? false;
    final isAuthBusy = ref.watch(authProvider).isLoading;
    final isLoading =
        ref.watch(needsProfileProvider) ||
        opened.isLoading ||
        !opened.hasValue ||
        hasConflict ||
        isAuthBusy;
    if (isLoading) return const AccountLoadingView();

    return AppScaffold(
      layout: AppScaffoldLayout.fill,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xl,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.xl,
              children: [
                const OnboardingQuestion(
                  title: ProfileStrings.nameTitle,
                  message: ProfileStrings.nameMessage,
                ),
                NameForm(
                  formKey: _form,
                  onSaved: ref.read(profileSyncProvider.notifier).saveName,
                ),
              ],
            ),
          ),
          AppButton(
            label: OnboardingStrings.continueLabel,
            onPressed: _form.submit,
          ),
        ],
      ),
    );
  }
}
