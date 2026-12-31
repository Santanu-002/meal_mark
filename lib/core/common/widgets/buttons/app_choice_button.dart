import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// One of several round options, such as an icon or a color. A ring shows the
/// selected one. To run an action, use `AppIconButton`.
class AppChoiceButton extends StatelessWidget {
  const AppChoiceButton({
    required this.label,
    required this.isSelected,
    required this.onPressed,
    required this.child,
    super.key,
  });

  /// Read by screen readers.
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  /// A round picture.
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    selected: isSelected,
    button: true,
    child: Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.xs),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              width: AppSizes.stroke,
              color: isSelected
                  ? context.colorScheme.primary
                  : Colors.transparent,
            ),
          ),
          child: child,
        ),
        // On top, so that the picture does not hide the splash.
        Positioned.fill(
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: AppHaptic.selection.on(onPressed),
            ),
          ),
        ),
      ],
    ),
  );
}
