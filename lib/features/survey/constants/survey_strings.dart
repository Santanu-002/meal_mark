/// Text for the survey.
abstract final class SurveyStrings {
  static const notifyTitle = 'Know when a meal is marked';
  static const notifyMessage =
      'Turn on notifications to get an update each time a meal is marked for '
      'you.';

  static const markingTitle = 'How should meals be marked?';
  static const markingMessage = 'You can change this in the settings later.';

  static const marksAlike = 'Same for all meals';
  static const marksAlikeHelp = 'Turn off to set up each meal on its own.';

  static const mealsTitle = 'Which meals do you take?';
  static const mealsMessage = 'Tap to add. You can rename and reorder them.';
  static const mealsRequired = 'Add at least one meal to continue';

  static const vendorsTitle = 'Who are they from?';
  static const vendorsMessage =
      'Add a tiffin service, mess, canteen or cook, and what they provide. '
      'You can also skip this.';

  static const paymentsTitle = 'Track payments too?';
  static const paymentsMessage =
      'You can set up or change this for each provider later.';
  static const trackPayments = 'Yes, track payments';
  static const trackPaymentsHelp =
      'See what you owe, and how much of your advance is left.';
  static const justMealsHelp = 'No prices or payments.';

  static const daysOffTitle = 'Any days off?';
  static const daysOffMessage =
      'Add when you are away, holidays, or days such as the 2nd and 4th '
      'Saturday. You can also do this later.';

  static const syncTitle = 'Keep your meals in your account?';
  static const syncMessage =
      'Your meals and payments stay on this phone either way.';
  static const sync = 'Sync with my account';
  static const syncHelp =
      'Also saves them on our servers, to use them on another phone.';

  static const continueLabel = 'Continue';
  static const skip = 'Skip';
  static const finish = 'Finish';
  static const back = 'Back';

  static String progress(int step, int total) => 'Question $step of $total';
}
