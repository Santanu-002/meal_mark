import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_theme.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// How much a button stands out, from most to least.
enum AppButtonVariant {
  /// Solid. The main action, at most one per screen.
  primary,

  /// Raised, for actions on top of colored or busy backgrounds.
  elevated,

  /// Filled with the selection color, for secondary actions.
  tonal,

  /// Only a border, for picking a value inside a form.
  outlined,

  /// Tonal in the error colors, for removing something.
  errorTonal,

  /// No background, for the least important actions.
  text,

  /// A link: text with no padding, to place among other text.
  plain,
}

enum AppButtonShape {
  /// The shape set in [AppTheme].
  rounded(null),
  pill(StadiumBorder()),
  square(RoundedRectangleBorder());

  const AppButtonShape(this.border);

  final OutlinedBorder? border;
}

/// The app's button. Its colors and sizes come from [AppTheme].
///
/// It is disabled while [onPressed] is null or [isLoading] is true.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.shape = AppButtonShape.rounded,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.haptic = AppHaptic.tap,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonShape shape;
  final Widget? icon;

  /// At the far end, such as the arrow of a menu. The label then starts at the
  /// other end, and the button fills its width, like a field.
  final Widget? trailingIcon;
  final bool isLoading;
  final AppHaptic haptic;

  @override
  Widget build(BuildContext context) {
    final onPressed = haptic.on(isLoading ? null : this.onPressed);
    final style = ButtonStyle(
      shape: shape.border == null ? null : WidgetStatePropertyAll(shape.border),
    );
    final child = _ButtonContent(
      label: label,
      icon: icon,
      trailingIcon: trailingIcon,
      isLoading: isLoading,
    );

    return switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.elevated => ElevatedButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.tonal => FilledButton.tonal(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.errorTonal => FilledButton.tonal(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colorScheme.errorContainer,
          foregroundColor: context.colorScheme.onErrorContainer,
          shape: shape.border,
        ),
        child: child,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.plain => TextButton(
        onPressed: onPressed,
        style: AppTheme.plainButton,
        child: child,
      ),
    };
  }
}

/// Covers the label with a spinner while loading, so the button keeps its size
/// and screen readers still read the label.
class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.trailingIcon,
    required this.isLoading,
  });

  final String label;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      Visibility.maintain(
        visible: !isLoading,
        child: Row(
          mainAxisSize: trailingIcon == null
              ? MainAxisSize.min
              : MainAxisSize.max,
          spacing: AppSpacing.sm,
          children: [
            ?icon,
            if (trailingIcon == null)
              Flexible(child: Text(label, textAlign: TextAlign.center))
            else ...[
              Expanded(child: Text(label)),
              ?trailingIcon,
            ],
          ],
        ),
      ),
      if (isLoading)
        SizedBox.square(
          dimension: AppSizes.icon,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: IconTheme.of(context).color,
          ),
        ),
    ],
  );
}
