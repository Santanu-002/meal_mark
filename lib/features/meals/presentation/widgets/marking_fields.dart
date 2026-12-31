import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

/// How a meal is marked. Its switches reach the edges.
class MarkingFields extends StatelessWidget {
  const MarkingFields({required this.meal, required this.onChanged, super.key});

  final Meal meal;
  final ValueChanged<Meal> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppSwitchField(
        label: MarkingStrings.markAutomatically,
        help: MarkingStrings.markAutomaticallyHelp,
        value: meal.isAutomatic,
        onChanged: (isAutomatic) => onChanged(
          isAutomatic
              ? meal.markedFrom(DateTime.now())
              : meal.copyWith(autoFrom: null),
        ),
      ),
      if (meal.isAutomatic)
        SidePadding(
          child: AutoDelayDropdown(
            minutes: meal.autoDelay,
            onChanged: (minutes) =>
                onChanged(meal.copyWith(autoDelay: minutes)),
          ),
        )
      else
        AppSwitchField(
          label: MealsStrings.blankNotTaken,
          help: MealsStrings.blankNotTakenHelp,
          value: meal.isBlankNotTaken,
          onChanged: (isBlankNotTaken) =>
              onChanged(meal.copyWith(isBlankNotTaken: isBlankNotTaken)),
        ),
    ],
  );
}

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
