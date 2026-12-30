import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

enum AppSnackBarType {
  info(Icons.info_outline),
  success(Icons.check_circle_outline),
  warning(Icons.warning_amber_outlined),
  error(Icons.error_outline);

  const AppSnackBarType(this.icon);

  final IconData icon;

  StatusColors colorsOf(AppColors colors) => switch (this) {
    info => colors.infoMessage,
    success => colors.successMessage,
    warning => colors.warningMessage,
    error => colors.errorMessage,
  };
}

/// A short message fixed to the bottom of the screen.
/// Show it with `context.showSnackBar`.
abstract final class AppSnackBar {
  /// Replaces any message already showing, so messages never queue up.
  static void show(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    final colors = type.colorsOf(context.colors);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: colors.tint,
          content: Row(
            spacing: AppSpacing.md,
            children: [
              Icon(type.icon, color: colors.text),
              Expanded(
                child: Text(
                  message,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: colors.text,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
