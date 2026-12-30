import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor.freezed.dart';

enum VendorColor { orange, green, blue, purple, pink, teal, amber, brown }

enum VendorIcon { tiffin, restaurant, home, canteen, cafe, delivery }

/// Someone meals come from: a tiffin service, mess, canteen or cook. The UI
/// says "provider", which in code means Riverpod.
@freezed
abstract class Vendor with _$Vendor {
  const factory Vendor({
    required String id,
    required String name,
    required VendorColor color,
    @Default(VendorIcon.tiffin) VendorIcon icon,
    @Default(false) bool isArchived,
  }) = _Vendor;

  static const maxNameLength = 30;
}
