import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';

/// Shows how a meal or vendor looks, at the start of the field for its name.
/// Opens a `LookSheet` to change that.
class LookButton extends StatelessWidget {
  const LookButton({
    required this.icon,
    required this.color,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: MealsStrings.changeLook,
    // Its own Material, because the field would hide the splash.
    child: Semantics(
      button: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: AppRadius.md,
          onTap: AppHaptic.tap.on(onPressed),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.xs,
              children: [
                RoundIcon(icon, color: color),
                const Icon(AppIcons.expand),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
