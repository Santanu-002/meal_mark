import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/constants/home_strings.dart';
import 'package:meal_mark/features/home/presentation/widgets/app_version_text.dart';

/// Which app this is, and who made it.
class SettingsFooter extends StatelessWidget {
  const SettingsFooter({super.key});

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.xs,
    children: [
      const AppVersionText(),
      Text(
        HomeStrings.copyright,
        textAlign: TextAlign.center,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}
