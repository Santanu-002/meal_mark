import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/services/database/db_service.dart';

class VendorDbService extends DbService {
  const VendorDbService(super.db);

  Stream<List<VendorRow>> watch(String ownerId) =>
      (db.select(db.vendors)
            ..where((row) => row.ownerId.equals(ownerId))
            ..orderBy([(row) => OrderingTerm.asc(row.rowId)]))
          .watch();

  Future<void> save(VendorRow vendor) =>
      db.into(db.vendors).insertOnConflictUpdate(vendor);

  Future<VendorRow> archive(String vendorId) async {
    final archived =
        await (db.update(db.vendors)..where((row) => row.id.equals(vendorId)))
            .writeReturning(const VendorsCompanion(isArchived: Value(true)));
    return archived.single;
  }
}
