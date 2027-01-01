import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_list_item.dart';

/// Meals that can be opened, and dragged into another order: by the handle, or
/// anywhere after a long press. One that is dropped stays there while the new
/// order is saved.
class MealList extends StatefulWidget {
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

  @override
  State<MealList> createState() => _MealListState();
}

class _MealListState extends State<MealList> {
  late List<Meal> _meals = widget.meals;

  @override
  void didUpdateWidget(MealList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!listEquals(widget.meals, oldWidget.meals)) _meals = widget.meals;
  }

  void _reorder(int from, int to) {
    final meals = [..._meals];
    meals.insert(to, meals.removeAt(from));
    setState(() => _meals = meals);
    widget.onReordered(meals);
  }

  @override
  Widget build(BuildContext context) => ReorderableListView.builder(
    padding: widget.padding,
    buildDefaultDragHandles: false,
    header: widget.header,
    footer: widget.footer,
    itemCount: _meals.length,
    onReorderItem: _reorder,
    onReorderStart: (_) => AppHaptic.tap.play(),
    onReorderEnd: (_) => AppHaptic.selection.play(),
    // The default draws a square background behind the card.
    proxyDecorator: (child, _, animation) => ScaleTransition(
      scale: animation.drive(Tween(begin: 1, end: 1.03)),
      child: child,
    ),
    itemBuilder: (_, index) => MealListItem(
      key: ValueKey(_meals[index].id),
      meal: _meals[index],
      index: index,
      onTap: widget.onTap,
    ),
  );
}
