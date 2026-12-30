import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';

/// A small colored label for the state of something, such as "Eaten". For a
/// plain label, use `AppTag`.
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    required this.label,
    required this.status,
    this.icon,
    super.key,
  });

  final String label;
  final AppStatus status;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = status.colorsOf(context.colors);

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: colors.tint,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs / 2,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            if (icon != null)
              Icon(icon, size: AppSizes.smallIcon, color: colors.text),
            Flexible(
              child: Text(
                label,
                style: context.textTheme.labelMedium?.copyWith(
                  color: colors.text,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
