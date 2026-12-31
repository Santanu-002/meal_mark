import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_status.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// Whether a meal was eaten, skipped, or something else, in a word.
class MealStateLabel extends StatelessWidget {
  const MealStateLabel(this.state, {super.key});

  final DayMealState state;

  @override
  Widget build(BuildContext context) {
    final label = MealsStrings.stateOf(state);

    return switch (state) {
      DayMealState.eaten => AppStatusBadge(
        label: label,
        status: AppStatus.success,
        icon: Icons.check_rounded,
      ),
      DayMealState.skipped => AppStatusBadge(
        label: label,
        status: AppStatus.info,
        icon: Icons.remove_rounded,
      ),
      DayMealState.unmarked => AppStatusBadge(
        label: label,
        status: AppStatus.warning,
        icon: Icons.question_mark_rounded,
      ),
      _ => AppTag(label),
    };
  }
}
