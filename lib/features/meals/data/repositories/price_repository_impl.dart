import 'package:fpdart/fpdart.dart';

import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/features/meals/data/datasources/price_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor_price.dart';
import 'package:meal_mark/features/meals/domain/repositories/price_repository.dart';

class PriceRepositoryImpl implements PriceRepository {
  const PriceRepositoryImpl(this._local);

  final PriceLocalDataSource _local;

  @override
  Stream<List<VendorPrice>> watchPrices(String ownerId) =>
      _local.watchPrices(ownerId);

  @override
  Future<Result<Unit>> savePrices(
    List<VendorPrice> prices, {
    List<VendorPrice> removed = const [],
  }) => runCatchingUnit(
    () => _local.savePrices(
      prices,
      removed: [for (final price in removed) price.id],
    ),
  );
}
