import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';

abstract interface class PriceRepository {
  /// Of all the user's vendors, latest first.
  Stream<List<VendorPrice>> watchPrices(String ownerId);

  /// Adds or changes [price]. Another one for the same meals and date goes.
  Future<Result<Unit>> savePrice(VendorPrice price);

  Future<Result<Unit>> removePrice(String priceId);
}
