import 'package:dartx/dartx.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/constants/auth_strings.dart';
import 'package:meal_mark/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/profile/domain/entities/profile.dart';

/// Completes registration by asking for a name.
class NameForm extends StatefulWidget {
  const NameForm({required this.onSubmitted, this.suggestion, super.key});

  final String? suggestion;
  final ValueChanged<String> onSubmitted;

  @override
  State<NameForm> createState() => _NameFormState();
}

class _NameFormState extends State<NameForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(
    text: widget.suggestion?.characters.take(Profile.maxNameLength).string,
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState!.validate()) widget.onSubmitted(_name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;

    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(OnboardingStrings.nameTitle, style: text.displaySmall),
          const SizedBox(height: AppSpacing.md),
          Text(OnboardingStrings.nameMessage, style: text.bodyLarge),
          const SizedBox(height: AppSpacing.xl),
          AppTextField(
            label: OnboardingStrings.nameLabel,
            controller: _name,
            autofocus: true,
            maxLength: Profile.maxNameLength,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.name],
            validator: (name) =>
                name.isNullOrBlank ? OnboardingStrings.nameRequired : null,
            onSubmitted: (_) => _submit(),
          ),
          const Spacer(),
          const SizedBox(height: AppSpacing.xl),
          AppButton(label: OnboardingStrings.continueLabel, onPressed: _submit),
          const SizedBox(height: AppSpacing.sm),
          const SignOutButton(label: AuthStrings.useDifferentAccount),
        ],
      ),
    );
  }
}
