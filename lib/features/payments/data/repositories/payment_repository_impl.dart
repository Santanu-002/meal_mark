import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/payments/data/datasources/payment_local_datasource.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';
import 'package:meal_mark/features/payments/domain/entities/terms_change.dart';
import 'package:meal_mark/features/payments/domain/entities/vendor_entry.dart';
import 'package:meal_mark/features/payments/domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._local);

  final PaymentLocalDataSource _local;

  @override
  Stream<List<PaymentTerms>> watchTerms(String ownerId) =>
      _local.watchTerms(ownerId);

  @override
  Stream<List<VendorEntry>> watchEntries(String ownerId) =>
      _local.watchEntries(ownerId);

  @override
  Future<Result<Unit>> save({
    List<PaymentTerms> terms = const [],
    List<VendorPrice> prices = const [],
    List<VendorEntry> entries = const [],
    List<MealMark> marks = const [],
  }) => runCatchingUnit(
    () => _local.save(
      terms: terms,
      prices: prices,
      entries: entries,
      marks: marks,
    ),
  );

  @override
  Future<Result<Unit>> change(TermsChange change) =>
      runCatchingUnit(() => _local.change(change));

  @override
  Future<Result<Unit>> removeEntry(String entryId) =>
      runCatchingUnit(() => _local.removeEntry(entryId));

  @override
  Future<Result<Unit>> removeTerms(String vendorId) =>
      runCatchingUnit(() => _local.removeTerms(vendorId));

  @override
  Future<Result<Unit>> chargeFixed(String ownerId, DateTime today) =>
      runCatchingUnit(() => _local.chargeFixed(ownerId, today));
}
