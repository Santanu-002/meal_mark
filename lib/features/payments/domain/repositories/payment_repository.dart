import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/terms_change.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';

/// How the user's vendors are paid, and what was paid.
abstract interface class PaymentRepository {
  Stream<List<PaymentTerms>> watchTerms(String ownerId);

  /// Newest first.
  Stream<List<VendorEntry>> watchEntries(String ownerId);

  /// Saves everything together. The [marks] never replace the user's own.
  Future<Result<Unit>> save({
    List<PaymentTerms> terms = const [],
    List<VendorPrice> prices = const [],
    List<VendorEntry> entries = const [],
    List<MealMark> marks = const [],
  });

  Future<Result<Unit>> change(TermsChange change);

  Future<Result<Unit>> removeEntry(String entryId);

  /// Stops tracking a vendor's payments, and forgets the prices and entries.
  Future<Result<Unit>> removeTerms(String vendorId);

  /// Adds the fixed amounts that are due by [today], each only once.
  Future<Result<Unit>> chargeFixed(String ownerId, DateTime today);
}
