import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/common/widgets/common_widgets.dart';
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
          label: SurveyStrings.notNow,
          variant: AppButtonVariant.tonal,
          onPressed: () => Navigator.pop(context, false),
        ),
        primary: AppButton(
          label: SurveyStrings.turnOn,
          onPressed: () => Navigator.pop(context, true),
        ),
      ),
    ],
  );
}
