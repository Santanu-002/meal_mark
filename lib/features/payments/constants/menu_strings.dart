import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';

/// Text for menus, and for what a changed price does.
abstract final class MenuStrings {
  static const title = 'Weekly menu';
  static const none = 'For a different dish or price on some days.';
  static const add = 'Add a menu';
  static const edit = 'Edit menu';
  static const copyLast = 'Copy the last menu';
  static const help =
      'Fill in the days with their own price. The other days use the usual '
      'price.';
  static const dishHint = 'Dish';
  static const price = 'Price';
  static const dayRequired = 'Enter the price of at least one day';
  static const endsOn = 'Until (optional)';
  static const removeTitle = 'Remove this menu?';
  static const removeMessage =
      'All meals it was used for get the price before it, if there is one. To '
      'keep those, choose a last day instead.';
  static const comesFirst = 'Days on the menu keep their own price.';

  static String until(String date) => 'Until $date';
  static String daysOf(int days) => days == 1 ? '1 day' : '$days days';

  /// Such as `This changes 5 meals you already had: ₹50 more to pay.`
  static String effectOf(PriceEffect effect) => [
    'This changes ${MarkingStrings.mealsOf(effect.meals)} you already had: '
        '${switch (effect.paise) {
          0 => 'the total stays the same',
          > 0 => '${effect.paise.asRupees} more to pay',
          _ => '${(-effect.paise).asRupees} less to pay',
        }}.',
    if (effect.changesEarlierBill)
      'Some are on an earlier bill, which you may have paid already.',
  ].join(' ');
}
