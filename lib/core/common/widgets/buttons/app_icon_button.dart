import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';

/// How much an icon button stands out, from most to least.
enum AppIconButtonVariant {
  /// Softly tinted, for the main action of a row.
  tonal,

  /// No background.
  plain,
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
      tooltip: label,
      icon: Icon(icon),
      onPressed: haptic.on(onPressed),
    ),
    AppIconButtonVariant.plain => IconButton(
      tooltip: label,
      icon: Icon(icon),
      onPressed: haptic.on(onPressed),
    ),
  };
}
