import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/widgets/google_sign_in_button.dart';
import 'package:meal_mark/features/auth/presentation/widgets/skip_sign_in_button.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/fade_slide_in.dart';
import 'package:meal_mark/features/onboarding/presentation/widgets/marked_plate.dart';

/// The first screen for signed-out users. It continues from the splash screen.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      isScrollable: true,
      backgroundColor: context.colors.brand,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSizes.illustrationMinHeight,
              ),
              child: const MarkedPlate(),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const _Introduction(),
          const SizedBox(height: AppSpacing.xl),
          const GoogleSignInButton(),
          const SizedBox(height: AppSpacing.sm),
          const SkipSignInButton(),
        ],
      ),
    );
  }
}

class _Introduction extends StatelessWidget {
  const _Introduction();

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final color = context.colors.onBrand;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        FadeSlideIn(
          delay: const Duration(milliseconds: 500),
          child: Text(
            OnboardingStrings.welcomeTitle,
            style: text.displayMedium?.copyWith(color: color),
          ),
        ),
        FadeSlideIn(
          delay: const Duration(milliseconds: 750),
          child: Text(
            OnboardingStrings.welcomeMessage,
            style: text.bodyLarge?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
