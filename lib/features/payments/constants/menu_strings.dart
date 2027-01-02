import 'package:meal_mark/core/extensions/money_extensions.dart';
import 'package:meal_mark/features/meals/constants/marking_strings.dart';
import 'package:meal_mark/features/payments/domain/ledger.dart';
import 'package:meal_mark/features/payments/domain/price_change.dart';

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
  static const afterEnd = 'After that, the usual price applies.';
  static const replacesOther =
      'This replaces the one that starts on the same date.';
  static const removeTitle = 'Remove this menu?';
  static const removeMessage =
      'All meals it was used for get the price before it, if there is one. To '
      'keep those, choose a last day instead.';
  static const comesFirst =
      'Menu prices come first, unless a meal has its own price.';

  static String until(String date) => 'Until $date';

  /// What a new price replaces, and what it changes about meals that are marked
  /// already. Null if that is nothing.
  static String? previewOf(PricePreview preview) {
    final text = [
      if (preview.replacesOther) replacesOther,
      if (preview.effect case final effect?) effectOf(effect),
    ].where((part) => part.isNotEmpty).join(' ');
    return text.isEmpty ? null : text;
  }

  /// Such as `This changes 5 meals you already had: ₹50 more to pay.`
  static String effectOf(PriceEffect effect) => [
    if (effect.meals > 0)
      'This changes ${MarkingStrings.mealsOf(effect.meals)} you already had: '
          '${_differenceOf(effect.paise)}.',
    if (effect.unpriced > 0)
      '${MarkingStrings.mealsOf(effect.unpriced)} will be left without a price.',
    if (effect.changesEarlierBill)
      'Some are on an earlier bill, which you may have paid already.',
    if (effect.changesMatchedBill)
      'You matched their total after these meals. If that already covered the '
          'price, remove “To match their total” from the bill.',
  ].join(' ');

  static String _differenceOf(int paise) => switch (paise) {
    0 => 'the total stays the same',
    > 0 => '${paise.asRupees} more to pay',
    _ => '${(-paise).asRupees} less to pay',
  };
}
