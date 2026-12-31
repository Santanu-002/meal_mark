import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_price.freezed.dart';

/// What a vendor asks for a plate, from a date on.
@freezed
abstract class VendorPrice with _$VendorPrice {
  const factory VendorPrice({
    required String id,
    required String vendorId,

    /// Null for every meal without its own price.
    String? mealId,

    /// From 1 for Monday, on a menu. Null for every day.
    int? weekday,
    required DateTime startsOn,

    /// The last day it applies, if any.
    DateTime? endsOn,
    required int pricePaise,

    /// What is served.
    String? dish,
  }) = _VendorPrice;

  const VendorPrice._();

  static const maxDishLength = 40;

  bool get isOnMenu => weekday != null;

  /// Whether only one of them can be used: both are the same menu, or a price
  /// for the same meals from the same date.
  bool replaces(VendorPrice other) =>
      vendorId == other.vendorId &&
      mealId == other.mealId &&
      startsOn == other.startsOn &&
      isOnMenu == other.isOnMenu;
}
