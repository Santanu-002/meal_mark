import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Stands in for a part of the app that could not be drawn. That may be all of
/// it, so this brings its own theme.
class BrokenPart extends StatelessWidget {
  const BrokenPart({super.key});

  @override
  Widget build(BuildContext context) {
    final phone = WidgetsBinding.instance.platformDispatcher;
    final theme = switch (phone.platformBrightness) {
      Brightness.dark => AppTheme.dark,
      Brightness.light => AppTheme.light,
    };

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: theme.colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Center(
            child: Text(
              AppStrings.partIsBroken,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
