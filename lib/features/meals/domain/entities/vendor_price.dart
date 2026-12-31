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
    required DateTime startsOn,
    required int pricePaise,
  }) = _VendorPrice;
}
