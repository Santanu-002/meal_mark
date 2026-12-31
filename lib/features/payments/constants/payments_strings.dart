import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/meals/constants/meals_strings.dart';
import 'package:meal_mark/features/payments/domain/account.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// Text for payments.
abstract final class PaymentsStrings {
  static const payments = 'Payments';
  static const setUp = 'Set up payments';
  static const notSetUp = 'Not set up yet';
  static const howYouPay = 'How you pay';

  static const offerTitle = 'Track what you pay?';
  static const offerMessage =
      'Know what you owe each provider, and how much of your advance is left.';
  static const justMeals = 'Just track meals';

  static const charging = 'How do they charge?';
  static const platePriceHelp =
      'Leave empty if you don’t know it yet, or if it changes by day';
  static const billAmount = 'Amount of each bill';

  static const cycle = 'How often do you settle up?';
  static const cycleDays = 'Number of days';
  static const billFrom = 'Bills start on';
  static const changedBills = 'Which bills does this change?';
  static const countFrom = 'Count meals from';

  static const timing = 'When do you pay?';
  static const answerRequired = 'Choose an answer';
  static const paidAmount = 'How much did you pay?';
  static const paidOn = 'Paid on';
  static const useFrom = 'For meals from';

  static const stopTitle = 'Stop tracking payments?';
  static const stopMessage =
      'Their prices and payments will be removed. Marked meals are kept.';

  static const removeSetupTitle = 'Remove these answers?';
  static const removeSetupMessage = 'You can set this up again, now or later.';

  static const nothingDue = 'Nothing due';
  static const due = 'Due now';
  static const thisBill = 'This bill so far';
  static const paidAhead = 'Paid ahead';
  static const removedProvider = 'You removed this provider.';
  static const removedWithPayments =
      'You removed this provider. If their last bill is still open, you can add '
      'it as a charge.';

  static const addPayment = 'Add a payment';
  static const addOther = 'Add a charge, discount or refund';
  static const entries = 'Payments and more';
  static const noEntries =
      'Payments, extra charges, discounts and refunds will show here.';
  static const kind = 'What is it?';
  static const amount = 'Amount';
  static const date = 'Date';
  static const note = 'Note (optional)';
  static const forLater = 'For meals from a certain date';
  static const forLaterHelp = 'Earlier meals are not paid from it.';
  static const removeEntryTitle = 'Remove this?';
  static const removeEntryMessage = 'What you owe is worked out without it.';

  static const prices = 'Prices';
  static const noPrices = 'Meals count once you add what a plate costs.';
  static const addPrice = 'Add a price';
  static const editPrice = 'Edit price';
  static const pricedMeal = 'For';
  static const allMeals = 'All meals';
  static const startsOn = 'Starts on';
  static const removePriceTitle = 'Remove this price?';
  static const removePriceMessage =
      'Meals from then on use the price before it, if there is one.';

  static String sameAs(String provider) => 'Same as $provider';
  static String paidQuestion(String provider) =>
      'Have you already paid $provider?';

  /// A null [date] is today.
  static String owedOn(String? date) => date == null
      ? 'How much do you owe today?'
      : 'How much did you owe on $date?';

  static String from(String date) => 'From $date';
  static String forMealsFrom(String date) => 'For meals from $date';
  static String clearFirst(int paise) =>
      'Clear the ${paise.asRupees} due first';
  static String unpriced(int meals) => meals == 1
      ? '1 meal is not counted, because its price is not set.'
      : '$meals meals are not counted, because their price is not set.';

  static String withoutPrice(int meals) =>
      '${MarkingStrings.mealsOf(meals)} without a price';
  static String appliesFrom(String date) =>
      'This applies from $date. The bill before it stays as it is.';

  static const pricesEnd =
      'Prices and menus you added end then, even if you change back later.';

  static const needsPrice = 'Add the price of a plate to see what is left.';
  static const allUsed = 'All of it is used today';
  static String leftToday(int paise) => '${paise.asRupees} left today';
  static String moreToPay(int paise) => '${paise.asRupees} more to pay today';
  static String stillDue(int paise) =>
      '${paise.asRupees} is still due for earlier meals.';
  static String willBeMarked(int meals, String date) =>
      '${MarkingStrings.mealsOf(meals)} since $date will be marked as eaten. '
      'Days off you add are left out, and you can change any day later.';

  static String chargingOf(Charging charging) => switch (charging) {
    Charging.perPlate => 'Per plate',
    Charging.fixed => 'Fixed amount',
  };

  static String cycleOf(BillCycle cycle) => switch (cycle) {
    BillCycle.weekly => 'Weekly',
    BillCycle.twiceAMonth => 'Twice a month',
    BillCycle.monthly => 'Monthly',
    BillCycle.everyDays => 'Every few days',
    BillCycle.none => 'No fixed time',
  };

  static String changedBillsOf({required bool keepsBills}) =>
      keepsBills ? 'From the next one' : 'Earlier ones too';

  static String daysOf(int days) => days == 1 ? '1 day' : '$days days';

  static String answerOf(PaidAnswer answer) => switch (answer) {
    PaidAnswer.paid => 'Yes, I paid in advance',
    PaidAnswer.later => 'Not yet, I’ll pay in advance',
    PaidAnswer.after => 'No, I pay after the meals',
    PaidAnswer.owes => 'No, and I have old dues',
  };

  static String answerHelpOf(PaidAnswer answer) => switch (answer) {
    PaidAnswer.paid => 'Meals are taken from what you paid.',
    PaidAnswer.later => 'Add the payment once you make it.',
    PaidAnswer.after => 'What you eat adds up until you pay.',
    PaidAnswer.owes => 'Your next payment clears them first.',
  };

  static String timingOf({required bool paysInAdvance}) =>
      paysInAdvance ? 'In advance' : 'After the meals';

  static String noteHintOf(EntryKind kind) => switch (kind) {
    EntryKind.payment => 'Such as Paid by UPI',
    EntryKind.charge => 'Such as Extra roti',
    _ => 'Such as Festival offer',
  };

  static String kindOf(EntryKind kind) => switch (kind) {
    EntryKind.payment => 'Payment',
    EntryKind.discount => 'Discount',
    EntryKind.charge => 'Extra charge',
    EntryKind.refund => 'Refund',
    EntryKind.fixed => 'Fixed amount',
    EntryKind.openingDue => 'Old dues',
    EntryKind.openingAdvance => 'Left of an earlier payment',
    EntryKind.correctionUp ||
    EntryKind.correctionDown => 'To match their total',
  };

  /// Such as `₹80 a plate · Monthly`.
  static String summaryOf(
    Charging charging,
    int? paise,
    BillCycle cycle,
    int cycleDays,
  ) => [
    switch ((charging, paise)) {
      (Charging.perPlate, final paise?) => MealsStrings.perPlate(paise),
      (Charging.fixed, final paise?) => '${paise.asRupees} for each bill',
      _ => chargingOf(charging),
    },
    cycle == BillCycle.everyDays
        ? 'Every ${daysOf(cycleDays)}'
        : cycleOf(cycle),
  ].join(' · ');

  static String dueOf(int paise) => '${paise.asRupees} due';
  static String aheadOf(int paise) => '${paise.asRupees} paid ahead';

  /// Such as `₹280 due · ₹2,920 paid ahead`.
  static String balanceOf(Account account) => [
    if (account.due > 0) dueOf(account.due),
    if (account.dueLater > 0) '${account.dueLater.asRupees} on this bill',
    if (account.advance > 0) aheadOf(account.advance),
    if (account.unpricedMeals > 0) withoutPrice(account.unpricedMeals),
    if (account.isSettled) nothingDue,
  ].join(' · ');
}
