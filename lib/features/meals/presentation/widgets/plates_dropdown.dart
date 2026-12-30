import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

class PlatesDropdown extends StatelessWidget {
  const PlatesDropdown({
    required this.halfPlates,
    required this.onChanged,
    this.label = MealsStrings.plates,
    super.key,
  });

  final int halfPlates;
  final ValueChanged<int> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) => AppDropdown(
    label: label,
    value: halfPlates,
    options: List.generate(Meal.maxHalfPlates, (index) => index + 1),
    labelOf: MealsStrings.platesOf,
    onChanged: onChanged,
  );
}
