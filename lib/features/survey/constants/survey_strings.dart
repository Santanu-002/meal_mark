/// Text for the survey.
abstract final class SurveyStrings {
  static const mealsTitle = 'Which meals do you take?';
  static const mealsMessage = 'Tap to add. You can rename and reorder them.';
  static const mealsRequired = 'Add at least one meal to continue';

  static const vendorsTitle = 'Who are they from?';
  static const vendorsMessage =
      'Add a tiffin service, mess, canteen or cook, and what they provide. '
      'You can also skip this.';

  static const continueLabel = 'Continue';
  static const skip = 'Skip';
  static const finish = 'Finish';
  static const back = 'Back';

  static String progress(int step, int total) => 'Question $step of $total';
}
