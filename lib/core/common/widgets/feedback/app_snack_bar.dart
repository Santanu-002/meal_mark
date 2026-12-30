import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

extension AppSnackBar on BuildContext {
  /// Shows a short message fixed to the bottom of the screen. It replaces any
  /// message already showing, so messages never queue up. All but plain
  /// information can be felt.
  void showSnackBar(
    String message, {
    AppStatus type = AppStatus.info,
    Widget? prefix,
  }) {
    switch (type) {
      case AppStatus.info:
        break;
      case AppStatus.success:
        AppHaptic.success.play();
      case AppStatus.warning:
        AppHaptic.warning.play();
      case AppStatus.error:
        AppHaptic.error.play();
    }
    final colors = type.colorsOf(this.colors);
    final text = Text(
      message,
      style: textTheme.bodyMedium?.copyWith(color: colors.text),
    );

    ScaffoldMessenger.of(this)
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
