import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/time_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/week_times.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_visuals.dart';
import 'package:meal_mark/features/meals/presentation/widgets/round_icon.dart';

/// Meals that can be opened, and dragged into another order: by the handle, or
/// anywhere after a long press.
class MealList extends StatelessWidget {
  const MealList({
    required this.meals,
    required this.onTap,
    required this.onReordered,
    this.header,
    this.footer,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final List<Meal> meals;
  final ValueChanged<Meal> onTap;
  final ValueChanged<List<Meal>> onReordered;
  final Widget? header;
  final Widget? footer;
  final EdgeInsets padding;

  void _reorder(int from, int to) {
    final meals = [...this.meals];
    meals.insert(to, meals.removeAt(from));
    onReordered(meals);
  }

  @override
  Widget build(BuildContext context) => ReorderableListView.builder(
    padding: padding,
    buildDefaultDragHandles: false,
    header: header,
    footer: footer,
    itemCount: meals.length,
    onReorderItem: _reorder,
    onReorderStart: (_) => AppHaptic.tap.play(),
    onReorderEnd: (_) => AppHaptic.selection.play(),
    // The default draws a square background behind the card.
    proxyDecorator: (child, _, animation) => ScaleTransition(
      scale: animation.drive(Tween(begin: 1, end: 1.03)),
      child: child,
    ),
    itemBuilder: (_, index) => _MealListItem(
      key: ValueKey(meals[index].id),
      meal: meals[index],
      index: index,
      onTap: onTap,
    ),
  );
}

class _MealListItem extends StatelessWidget {
  const _MealListItem({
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
        leading: RoundIcon(meal.icon.data),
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
            child: Icon(
              Icons.drag_handle_rounded,
              semanticLabel: MealsStrings.reorder,
            ),
          ),
        ),
        onTap: () => onTap(meal),
      ),
    ),
  );
}
