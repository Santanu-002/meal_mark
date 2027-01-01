import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/mark_change.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';
import 'package:meal_mark/features/meals/domain/entities/meals_to_keep.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';
import 'package:meal_mark/features/meals/domain/meal_plan.dart';

/// Text for the meals feature.
abstract final class MealsStrings {
  static const meals = 'Meals';
  static const addMeal = 'Add a meal';
  static const editMeal = 'Edit meal';
  static const mealName = 'Meal name';
  static const mealNameHint = 'Such as Lunch';
  static const noMealsOnDay = 'No meals on this day';
  static const noProviderMealsOnDay = 'No meals from them on this day';
  static const removeMeal = 'Remove meal';
  static const removeMealMessage =
      'It will no longer show up. Days you already marked are kept.';
  static const reorder = 'Drag to reorder';

  static const providers = 'Providers';
  static const addProvider = 'Add a provider';
  static const editProvider = 'Edit provider';
  static const providerName = 'Provider name';
  static const providerNameHint = 'Such as Sharma Tiffin';
  static const provider = 'Provider';
  static const noProvider = 'No provider';
  static const noProviders =
      'Add who your meals come from, such as a tiffin service, mess or canteen.';
  static const removedProviders = 'Removed';
  static const removeProvider = 'Remove provider';
  static const removeProviderMessage =
      'Your meals will no longer come from them. Days you already marked and '
      'payments are kept.';

  static const look = 'Icon and color';
  static const changeLook = 'Change the icon and color';
  static const icon = 'Icon';
  static const color = 'Color';
  static const automaticColor = 'Automatic';
  static const usualPlates = 'Usual plates';
  static const plates = 'Plates';
  static const usuallyFrom = 'Usually from';
  static const daysAndTime = 'Days and time';
  static const setTime = 'Set time';
  static const differentTime = 'Different time on a day';
  static const removeDifferentTime = 'Use the usual time';
  static const providedMeals = 'Which meals do they provide?';
  static const noProvidedMeals = 'No meals chosen';
  static const dayOff = 'Day off';
  static const blankNotTaken = 'Only count days I mark';
  static const blankNotTakenHelp = 'Days left blank will not ask to be marked.';

  static const nameRequired = 'Enter a name';
  static const nameTaken = 'You already have one with this name';

  static const today = 'Today';
  static const backToToday = 'Back to today';
  static const chooseDate = 'Choose a date';
  static const previousDay = 'Previous day';
  static const nextDay = 'Next day';
  static const previousMonth = 'Previous month';
  static const nextMonth = 'Next month';
  static const previousWeek = 'Previous week';
  static const nextWeek = 'Next week';
  static const showWeek = 'Show a week';
  static const showMonth = 'Show a month';
  static const allProviders = 'All';
  static const calendar = 'Calendar';
  static const calendarView = 'Calendar view';
  static const calendarColors = 'Colors show';
  static const example = 'Example';
  static const eaten = 'Eaten';
  static const skip = 'Skip';
  static const skipped = 'Skipped';
  static const notMarked = 'Not marked';
  static const comingUp = 'Coming up';
  static const edited = 'Edited';
  static const automatic = 'Auto';
  static const planned = 'Changed for this day';
  static const asUsual = 'As usual';
  static const takeIt = 'Take it this day';
  static const time = 'Time';

  static const platePrice = 'Price of a plate';
  static const changePrice = 'Price this time';
  static const stillCharged = 'Still charged';
  static const stillChargedHelp = 'You pay for it although you skipped it.';

  static const history = 'History';
  static const reasonTitle = 'Why? (optional)';
  static const reasonNote = 'Reason';
  static const reasonHint = 'Such as Fasting';
  static const update = 'Update';
  static const changedByYou = 'Changed by you';
  static const backToUsual = 'Back to the usual plan';

  static const keepTitle = 'Which meals do you want to keep?';
  static const keepMessage =
      'Your account already has a backup. The meals you do not choose are '
      'removed.';
  static const keepRequired = 'Choose one to continue';
  static const replace = 'Replace';
  static const useDifferentAccount = 'Use a different account';

  static String keepOf(MealsToKeep keep) => switch (keep) {
    MealsToKeep.account => 'The ones in my account',
    MealsToKeep.device => 'The ones on this phone',
  };

  static String keepHelpOf(MealsToKeep keep) => switch (keep) {
    MealsToKeep.account => 'They replace everything on this phone.',
    MealsToKeep.device => 'They replace everything in your backup.',
  };

  static String replaceTitleOf(MealsToKeep keep) => switch (keep) {
    MealsToKeep.account => 'Replace what is on this phone?',
    MealsToKeep.device => 'Replace your backup?',
  };

  static String replaceMessageOf(MealsToKeep keep) => switch (keep) {
    MealsToKeep.account =>
      'The meals, marked days and payments on this phone will be removed. Your '
          'backup takes their place.',
    MealsToKeep.device =>
      'The meals, marked days and payments in it will be removed, also from '
          'your other phones. What is on this phone takes their place.',
  };

  static String takenDays(String provider, String days) =>
      '$days: from $provider. Tap a day to change it.';

  static String perPlate(int paise) => '${paise.asRupees} a plate';

  /// Two half plates are one plate.
  static String platesOf(int halves) {
    final whole = halves ~/ Meal.onePlate;
    final amount = '${whole == 0 ? '' : whole}${halves.isOdd ? '½' : ''}';
    return '$amount ${halves <= Meal.onePlate ? 'plate' : 'plates'}';
  }

  static String stateOf(DayMealState state) => switch (state) {
    DayMealState.eaten => eaten,
    DayMealState.skipped => skipped,
    DayMealState.upcoming => comingUp,
    DayMealState.off => dayOff,
    DayMealState.unmarked ||
    DayMealState.notTaken ||
    DayMealState.notStarted => notMarked,
  };

  static String viewOf(CalendarView view) => switch (view) {
    CalendarView.month => 'Month',
    CalendarView.week => 'Week',
  };

  static String colorsOf(CalendarColors colors) => switch (colors) {
    CalendarColors.vendor => 'The provider',
    CalendarColors.meal => 'The meal',
  };

  static String statusOf(MarkStatus status) => switch (status) {
    MarkStatus.planned => takeIt,
    MarkStatus.eaten => eaten,
    MarkStatus.skipped => skipped,
    MarkStatus.cleared || MarkStatus.unconfirmed => notMarked,
  };

  static String changeOf(MarkStatus status) => switch (status) {
    MarkStatus.planned => 'Changed in advance by you',
    MarkStatus.eaten => 'Marked by you',
    MarkStatus.skipped => 'Skipped by you',
    MarkStatus.cleared || MarkStatus.unconfirmed => 'Unmarked by you',
  };

  static String reasonOf(ChangeReason reason) => switch (reason) {
    ChangeReason.didNotEat => 'Didn’t eat',
    ChangeReason.ateOutside => 'Ate outside',
    ChangeReason.away => 'Away',
    ChangeReason.notDelivered => 'Not delivered',
    ChangeReason.extraPlate => 'Extra plate',
    ChangeReason.otherVendor => 'Other provider',
    ChangeReason.mistake => 'Marked by mistake',
    ChangeReason.other => 'Other',
  };

  static String mealIconOf(MealIcon icon) => switch (icon) {
    MealIcon.breakfast => 'Breakfast',
    MealIcon.lunch => 'Lunch',
    MealIcon.snacks => 'Snacks',
    MealIcon.dinner => 'Dinner',
    MealIcon.drink => 'Drink',
    MealIcon.fruit => 'Fruit',
  };

  static String vendorIconOf(VendorIcon icon) => switch (icon) {
    VendorIcon.tiffin => 'Tiffin',
    VendorIcon.restaurant => 'Restaurant',
    VendorIcon.home => 'Home',
    VendorIcon.canteen => 'Canteen',
    VendorIcon.cafe => 'Cafe',
    VendorIcon.delivery => 'Delivery',
  };

  static String colorOf(LabelColor color) => switch (color) {
    LabelColor.orange => 'Orange',
    LabelColor.green => 'Green',
    LabelColor.blue => 'Blue',
    LabelColor.purple => 'Purple',
    LabelColor.pink => 'Pink',
    LabelColor.teal => 'Teal',
    LabelColor.amber => 'Amber',
    LabelColor.brown => 'Brown',
  };
}
