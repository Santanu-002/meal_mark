import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/feedback/app_skeleton.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// A meal in the calendar. Its shape tells the state, so color is never
/// needed to read it.
class MarkDot extends StatelessWidget {
  const MarkDot(this.state, {required this.color, super.key});

  final DayMealState state;
  final Color color;

  @override
  Widget build(BuildContext context) => Skeleton.replace(
    replacement: const Bone.circle(size: AppSizes.markDot),
    child: SizedBox.square(
      dimension: AppSizes.markDot,
      child: switch (state) {
        DayMealState.eaten => DecoratedBox(
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        DayMealState.upcoming => DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color),
          ),
        ),
        DayMealState.skipped => Center(
          child: Container(height: AppSizes.stroke, color: color),
        ),
        DayMealState.unmarked => Icon(
          AppIcons.notMarked,
          size: AppSizes.markDot,
          color: context.colorScheme.onSurfaceVariant,
        ),
        // Keeps the other meals in their places.
        DayMealState.notTaken ||
        DayMealState.off ||
        DayMealState.notStarted => Center(
          child: Container(
            width: AppSizes.emptyDot,
            height: AppSizes.emptyDot,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colorScheme.outlineVariant,
            ),
          ),
        ),
      },
    ),
  );
}
