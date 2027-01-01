import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_icons.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';

/// A meal in the list of all meals, which can be dragged to another place.
class MealListItem extends StatelessWidget {
  const MealListItem({
    required this.meal,
    required this.index,
    required this.onTap,
    super.key,
  });

  final Meal meal;
  final int index;
  final ValueChanged<Meal> onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: ReorderableDelayedDragStartListener(
      index: index,
      child: AppCardTile(
        leading: RoundIcon(meal.icon.data, color: meal.color?.of(context)),
        title: meal.name,
        subtitle: Text(
          [
            MealsStrings.platesOf(meal.halfPlates),
            ?meal.times.usualMinute?.asTime.format(context),
          ].join(' · '),
        ),
        trailing: ReorderableDragStartListener(
          index: index,
          child: const SizedBox.square(
            dimension: AppSizes.minTouchTarget,
            child: Icon(AppIcons.drag, semanticLabel: MealsStrings.reorder),
          ),
        ),
        onTap: () => onTap(meal),
      ),
    ),
  );
}
