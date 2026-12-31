import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/onboarding/constants/onboarding_strings.dart';

/// What the app is for. Fades in below the plate.
class WelcomeIntroduction extends StatelessWidget {
  const WelcomeIntroduction({super.key});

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
