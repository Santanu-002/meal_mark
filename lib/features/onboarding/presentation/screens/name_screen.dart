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
class NameScreen extends StatefulWidget {
  const NameScreen({required this.onSubmitted, this.suggestion, super.key});

  final String? suggestion;
  final ValueChanged<String> onSubmitted;

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen> {
  final _field = GlobalKey<FormFieldState<String>>();

  void _submit() {
    final field = _field.currentState!;
    if (field.validate()) widget.onSubmitted(field.value!.trim());
  }

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;

    return FillPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(OnboardingStrings.nameTitle, style: text.displaySmall),
          const SizedBox(height: AppSpacing.md),
          Text(OnboardingStrings.nameMessage, style: text.bodyLarge),
          const SizedBox(height: AppSpacing.xl),
          TextFormField(
            key: _field,
            initialValue: widget.suggestion,
            autofocus: true,
            maxLength: Profile.maxNameLength,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.name],
            decoration: const InputDecoration(
              labelText: OnboardingStrings.nameLabel,
              counterText: '',
            ),
            validator: (name) =>
                name.isNullOrBlank ? OnboardingStrings.nameRequired : null,
            onFieldSubmitted: (_) => _submit(),
          ),
          const Spacer(),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: _submit,
            child: const Text(OnboardingStrings.continueLabel),
          ),
          const SizedBox(height: AppSpacing.sm),
          const SignOutButton(label: AuthStrings.useDifferentAccount),
        ],
      ),
    );
  }
}
