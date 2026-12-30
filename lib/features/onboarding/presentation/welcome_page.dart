import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/auth/presentation/google_sign_in_button.dart';
import 'package:meal_mark/features/onboarding/presentation/marked_plate.dart';

/// The first screen for signed-out users. It continues from the splash screen.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: context.colors.brand,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.contentMaxWidth,
              ),
              child: const CustomScrollView(
                slivers: [
                  SliverFillRemaining(hasScrollBody: false, child: _Content()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(AppSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.xl,
      children: [
        Expanded(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 200),
            child: const MarkedPlate(),
          ),
        ),
        const _Introduction(),
        const GoogleSignInButton(),
      ],
    ),
  );
}

class _Introduction extends StatelessWidget {
  const _Introduction();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = context.colors.onBrand;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        Text(
          'Mark every meal.',
          style: text.displayMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.5,
            height: 1,
          ),
        ),
        Text(
          'Meal Mark keeps track of what you eat, one plate at a time.',
          style: text.bodyLarge?.copyWith(color: color),
        ),
      ],
    );
  }
}
