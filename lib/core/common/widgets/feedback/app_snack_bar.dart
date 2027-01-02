import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';

extension AppSnackBar on BuildContext {
  /// Shows a short message fixed to the bottom of the screen. It replaces any
  /// message already showing, so messages never queue up. All but plain
  /// information can be felt.
  void showSnackBar(String message, {AppStatus type = AppStatus.info}) {
    final haptic = switch (type) {
      AppStatus.info => null,
      AppStatus.success => AppHaptic.success,
      AppStatus.warning => AppHaptic.warning,
      AppStatus.error => AppHaptic.error,
    };
    haptic?.play();
    final colors = type.colorsOf(this.colors);

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: colors.tint,
          content: Text(
            message,
            style: textTheme.bodyMedium?.copyWith(color: colors.text),
          ),
        ),
      );
  }
}
