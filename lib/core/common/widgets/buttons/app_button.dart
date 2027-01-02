import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/common/widgets/buttons/app_button_content.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_theme.dart';

/// How much a button stands out, from most to least.
enum AppButtonVariant {
  /// Solid. The main action, at most one per screen or banner.
  primary,

  /// Filled with the selection color, for secondary actions.
  tonal,

  /// Filled with the lighter brand color, for a choice next to a tonal one.
  soft,

  /// Only a border, for picking a value inside a form.
  outlined,

  /// Tonal in the error colors, for removing something.
  errorTonal,

  /// No background, for the least important actions.
  text,

  /// A link: text with no padding, to place among other text.
  plain,
}

/// The app's button. Its colors and sizes come from [AppTheme].
///
/// It is disabled while [onPressed] is null or [isLoading] is true.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isIconLast = false,
    this.trailingIcon,
    this.isLoading = false,
    this.haptic = AppHaptic.tap,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? icon;

  /// Puts [icon] after the label, such as an arrow to the next page.
  final bool isIconLast;

  /// At the far end, such as the arrow of a menu. The label then starts at the
  /// other end, and the button fills its width, like a field.
  final Widget? trailingIcon;
  final bool isLoading;
  final AppHaptic haptic;

  @override
  Widget build(BuildContext context) {
    final onPressed = haptic.on(isLoading ? null : this.onPressed);
    final child = AppButtonContent(
      label: label,
      icon: icon,
      isIconLast: isIconLast,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
    );

    return switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: onPressed,
        child: child,
      ),
      AppButtonVariant.tonal => FilledButton.tonal(
        onPressed: onPressed,
        child: child,
      ),
      AppButtonVariant.soft => FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colors.brandTint,
          foregroundColor: context.colors.ink,
        ),
        child: child,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: onPressed,
        child: child,
      ),
      AppButtonVariant.errorTonal => FilledButton.tonal(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colorScheme.errorContainer,
          foregroundColor: context.colorScheme.onErrorContainer,
        ),
        child: child,
      ),
      AppButtonVariant.text => TextButton(onPressed: onPressed, child: child),
      AppButtonVariant.plain => TextButton(
        onPressed: onPressed,
        style: AppTheme.plainButton,
        child: child,
      ),
    };
  }
}
