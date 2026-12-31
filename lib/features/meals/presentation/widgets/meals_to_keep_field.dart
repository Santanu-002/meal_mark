import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';

/// Chooses between the meals of the account and those on this phone. Start
/// without a [value], as the other side is lost.
class MealsToKeepField extends StatelessWidget {
  const MealsToKeepField({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final MealsToKeep? value;
  final ValueChanged<MealsToKeep> onChanged;

  @override
  Widget build(BuildContext context) => AppOptionGroup(
    value: value,
    options: MealsToKeep.values,
    titleOf: MealsStrings.keepOf,
    messageOf: MealsStrings.keepHelpOf,
    requiredMessage: MealsStrings.keepRequired,
    onChanged: onChanged,
  );
}

/// Asks before the other side is deleted.
Future<bool> confirmMealsToKeep(BuildContext context, MealsToKeep keep) =>
    showConfirmDialog(
      context,
      title: MealsStrings.replaceTitleOf(keep),
      message: MealsStrings.replaceMessageOf(keep),
      confirmLabel: MealsStrings.replace,
    );
