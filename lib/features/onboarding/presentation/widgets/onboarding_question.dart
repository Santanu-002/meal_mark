import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// The question at the top of a page between signing in and home.
class OnboardingQuestion extends StatelessWidget {
  const OnboardingQuestion({
    required this.title,
    required this.message,
    super.key,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(title, style: context.textTheme.displaySmall),
        Text(message, style: context.textTheme.bodyLarge),
      ],
    ),
  );
}
