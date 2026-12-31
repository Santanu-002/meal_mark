import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

abstract interface class PriceRepository {
  /// Of all the user's vendors, latest first.
  Stream<List<VendorPrice>> watchPrices(String ownerId);

  /// Adds [prices] in place of [removed], and of others for the same meals and
  /// date.
  Future<Result<Unit>> savePrices(
    List<VendorPrice> prices, {
    List<VendorPrice> removed = const [],
  });
}
