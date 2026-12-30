import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_colors.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

enum AppSnackBarType {
  info,
  success,
  warning,
  error;

  StatusColors _colorsOf(AppColors colors) => switch (this) {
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
    Widget? prefix,
  }) {
    final colors = type._colorsOf(context.colors);
    final text = Text(
      message,
      style: context.textTheme.bodyMedium?.copyWith(color: colors.text),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: colors.tint,
          content: prefix == null
              ? text
              : Row(
                  spacing: AppSpacing.md,
                  children: [
                    IconTheme.merge(
                      data: IconThemeData(color: colors.text),
                      child: prefix,
                    ),
                    Expanded(child: text),
                  ],
                ),
        ),
      );
  }
}
