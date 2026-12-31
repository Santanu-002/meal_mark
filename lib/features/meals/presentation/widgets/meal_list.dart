import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list_item.dart';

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
    itemBuilder: (_, index) => MealListItem(
      key: ValueKey(meals[index].id),
      meal: meals[index],
      index: index,
      onTap: onTap,
    ),
  );
}
