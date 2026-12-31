import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// An icon on [color], or on a neutral one if there is none.
class RoundIcon extends StatelessWidget {
  const RoundIcon(this.icon, {this.color, super.key});

  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    width: AppSizes.avatar,
    height: AppSizes.avatar,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: color ?? context.colorScheme.secondaryContainer,
    ),
    child: Icon(
      icon,
      size: AppSizes.icon,
      color: color == null
          ? context.colorScheme.onSecondaryContainer
          : context.colors.onVendor,
    ),
  );
}
