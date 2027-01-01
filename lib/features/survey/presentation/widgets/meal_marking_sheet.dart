import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/constants/app_strings.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_choice.dart';

/// Chooses how one meal is marked. Closes with the new [Marking].
class MealMarkingSheet extends StatefulWidget {
  const MealMarkingSheet({
    required this.mealName,
    required this.marking,
    super.key,
  });

  final String mealName;
  final Marking marking;

  @override
  State<MealMarkingSheet> createState() => _MealMarkingSheetState();
}

class _MealMarkingSheetState extends State<MealMarkingSheet> {
  late var _marking = widget.marking;

  @override
  Widget build(BuildContext context) => AppSheet(
    title: widget.mealName,
    hasSidePadding: false,
    children: [
      MarkingChoice(
        marking: _marking,
        onChanged: (marking) => setState(() => _marking = marking),
      ),
      SidePadding(
        child: AppButton(
          label: AppStrings.save,
          onPressed: () => context.navigator.pop(_marking),
        ),
      ),
    ],
  );
}
