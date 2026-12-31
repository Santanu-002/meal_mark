import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/profile/constants/profile_strings.dart';

/// Asks how to call the user.
class NameQuestion extends StatelessWidget {
  const NameQuestion({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(ProfileStrings.nameTitle, style: context.textTheme.displaySmall),
        Text(ProfileStrings.nameMessage, style: context.textTheme.bodyLarge),
      ],
    ),
  );
}
