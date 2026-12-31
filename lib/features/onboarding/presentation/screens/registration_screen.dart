import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/extensions/form_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';
import 'package:meal_mark/features/profile/presentation/providers/profile_providers.dart';
import 'package:meal_mark/features/profile/presentation/widgets/name_form.dart';

/// Asks for a name alone, from someone whose meals are set up already. Others
/// give it in the survey. Before that, an account's profile has to load.
class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen({super.key});

  @override
  ConsumerState<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    if (ref.watch(needsProfileProvider)) {
      return AppScaffold(
        actions: const [SignOutButton()],
        body: AsyncView(
          // A finished sync of another account does not count.
          value: ref.watch(profileSyncProvider).unwrapPrevious(),
          onRetry: () => ref.invalidate(profileSyncProvider),
          // Another screen follows, so there is no shape to show yet.
          loading: const Center(child: CircularProgressIndicator()),
          builder: (_) => const Center(child: CircularProgressIndicator()),
        ),
      );
    }
    return AppScaffold(
      layout: AppScaffoldLayout.fill,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(ProfileStrings.nameTitle, style: context.textTheme.displaySmall),
          const SizedBox(height: AppSpacing.md),
          Text(ProfileStrings.nameMessage, style: context.textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.xl),
          NameForm(
            formKey: _form,
            onSaved: ref.read(profileSyncProvider.notifier).saveName,
          ),
          const Spacer(),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: OnboardingStrings.continueLabel,
            onPressed: _form.submit,
          ),
        ],
      ),
    );
  }
}
