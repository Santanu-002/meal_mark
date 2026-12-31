import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_skeleton.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';
import 'package:meal_mark/features/meals/presentation/widgets/mark_dot.dart';

/// A meal in the week view: its icon, filled when eaten and outlined when it is
/// coming up. Other states look as in the month.
class MarkIcon extends StatelessWidget {
  const MarkIcon(
    this.state, {
    required this.icon,
    required this.color,
    super.key,
  });

  final DayMealState state;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Skeleton.replace(
    replacement: const Bone.circle(size: AppSizes.markIcon),
    child: SizedBox.square(
      dimension: AppSizes.markIcon,
      child: switch (state) {
        DayMealState.eaten => DecoratedBox(
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          child: Icon(
            icon,
            size: AppSizes.icon,
            color: context.colors.onVendor,
          ),
        ),
        DayMealState.upcoming => DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
          child: Icon(icon, size: AppSizes.icon, color: color),
        ),
        _ => Center(child: MarkDot(state, color: color)),
      },
    ),
  );
}
