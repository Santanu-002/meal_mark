import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/app_haptic.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// Turns something on or off. All of it can be tapped, from edge to edge, so
/// place it where nothing else adds padding at the sides: turn that off with
/// `hasSidePadding` on the page or sheet.
class AppSwitchField extends StatelessWidget {
  const AppSwitchField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.help,
    super.key,
  });

  final String label;
  final String? help;
  final bool value;

  /// Null disables it.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final help = this.help;

    // Its own Material keeps the splash in place while the page scrolls.
    return Material(
      type: MaterialType.transparency,
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        // Material's 72 would add space to what is already between the fields.
        minTileHeight: AppSizes.minTouchTarget,
        minVerticalPadding: AppSpacing.xs,
        title: Text(
          label,
          style: context.textTheme.titleSmall?.copyWith(
            color: onChanged == null ? context.theme.disabledColor : null,
          ),
        ),
        subtitle: help == null ? null : Text(help),
        value: value,
        onChanged: AppHaptic.selection.onValue(onChanged),
      ),
    );
  }
}
