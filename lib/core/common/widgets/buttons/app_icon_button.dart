import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// How much an icon button stands out, from most to least.
enum AppIconButtonVariant {
  /// Filled with the selection color, for the main action of a row.
  tonal,

  /// No background.
  plain,

  /// Small, with an edge that keeps it apart from the picture it is on.
  badge,
}

/// Runs an action, shown as only an icon. To pick one of several options, use
/// `AppChoiceButton`.
///
/// It is disabled while [onPressed] is null.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.variant = AppIconButtonVariant.plain,
    this.haptic = AppHaptic.tap,
    super.key,
  });

  /// Shown on a long press, and read by screen readers.
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final AppIconButtonVariant variant;
  final AppHaptic haptic;

  @override
  Widget build(BuildContext context) => switch (variant) {
    AppIconButtonVariant.tonal => IconButton.filledTonal(
      // A list tile would otherwise use its own muted color.
      style: IconButton.styleFrom(
        foregroundColor: context.colorScheme.onSecondaryContainer,
      ),
      tooltip: label,
      icon: Icon(icon),
      onPressed: haptic.on(onPressed),
    ),
    AppIconButtonVariant.plain => IconButton(
      tooltip: label,
      icon: Icon(icon),
      onPressed: haptic.on(onPressed),
    ),
    AppIconButtonVariant.badge => IconButton.filledTonal(
      style: IconButton.styleFrom(
        fixedSize: const Size.square(AppSizes.badge),
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        iconSize: AppSizes.smallIcon,
        side: BorderSide(
          color: context.theme.scaffoldBackgroundColor,
          width: AppSizes.stroke,
        ),
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      tooltip: label,
      icon: Icon(icon),
      onPressed: haptic.on(onPressed),
    ),
  };
}
