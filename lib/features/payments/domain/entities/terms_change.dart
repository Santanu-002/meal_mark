import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

part 'terms_change.freezed.dart';

/// What has to be saved when a vendor is paid in another way.
@freezed
abstract class TermsChange with _$TermsChange {
  const factory TermsChange({
    required PaymentTerms terms,

    /// When it applies. Null if it only changes when bills of plates end.
    DateTime? startsOn,

    /// The fixed amount of the running bill, if it was not charged yet.
    VendorEntry? lastBill,

    /// These replace the prices from [startsOn] on. Null keeps those.
    List<VendorPrice>? prices,
  }) = _TermsChange;
}
