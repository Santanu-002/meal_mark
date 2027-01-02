import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

/// What the user enters for a weekday of a menu. It keeps what is not complete.
class MenuDay {
  MenuDay.of(VendorPrice? price)
    : dishText = price?.dish ?? '',
      pricePaise = price?.pricePaise;

  String dishText;
  int? pricePaise;

  /// Null if it is empty.
  String? get dish => dishText.trim().isEmpty ? null : dishText.trim();
}
