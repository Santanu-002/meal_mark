import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

/// How long after its time a meal is marked.
class AutoDelayDropdown extends StatelessWidget {
  const AutoDelayDropdown({
    required this.minutes,
    required this.onChanged,
    super.key,
  });

  final int minutes;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => AppDropdown(
    label: MarkingStrings.delay,
    value: minutes,
    options: Meal.autoDelays,
    labelOf: MarkingStrings.delayOf,
    onChanged: onChanged,
  );
}
