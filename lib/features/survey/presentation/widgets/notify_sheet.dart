import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/survey/constants/survey_strings.dart';

/// Offers to notify the user, who left that off. Closes with true if they want
/// it after all.
class NotifySheet extends StatelessWidget {
  const NotifySheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    title: SurveyStrings.notifyTitle,
    subtitle: SurveyStrings.notifyMessage,
    children: [
      AppButtonRow(
        secondary: AppButton(
          label: MarkingStrings.notNow,
          variant: AppButtonVariant.tonal,
          onPressed: () => context.navigator.pop(false),
        ),
        primary: AppButton(
          label: MarkingStrings.turnOn,
          onPressed: () => context.navigator.pop(true),
        ),
      ),
    ],
  );
}
