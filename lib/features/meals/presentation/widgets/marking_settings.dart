import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';
import 'package:meal_mark/features/meals/presentation/providers/meals_providers.dart';
import 'package:meal_mark/features/meals/presentation/widgets/marking_choice.dart';
import 'package:meal_mark/features/meals/presentation/widgets/meal_marking_list.dart';

/// How the user's meals are marked: all of them alike, or each on its own. Only
/// for loaded meals. It reaches the edges, for its switches.
class MarkingSettings extends ConsumerStatefulWidget {
  const MarkingSettings({super.key});

  @override
  ConsumerState<MarkingSettings> createState() => _MarkingSettingsState();
}

class _MarkingSettingsState extends ConsumerState<MarkingSettings> {
  /// Which of the two shows. Turning it on changes no meal, so that one tap
  /// does not lose what was set up for each.
  late var _marksAlike = !Marking.differs(ref.read(activeMealsProvider));

  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(activeMealsProvider);
    final differs = Marking.differs(meals);
    final hasSeveral = meals.length > 1;
    final editor = ref.read(mealEditorProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        if (hasSeveral)
          AppSwitchField(
            label: MarkingStrings.marksAlike,
            help: MarkingStrings.marksAlikeHelp,
            value: _marksAlike,
            onChanged: (marksAlike) => setState(() => _marksAlike = marksAlike),
          ),
        if (hasSeveral && !_marksAlike)
          SidePadding(
            child: MealMarkingList(
              meals: meals,
              markingOf: Marking.of,
              onChanged: editor.setMarkingOf,
            ),
          )
        else ...[
          if (differs)
            const SidePadding(child: Text(MarkingStrings.differsHelp)),
          MarkingChoice(
            marking: Marking.usualOf(meals),
            isUndecided: differs,
            onChanged: editor.markAll,
          ),
        ],
      ],
    );
  }
}
