import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:meal_mark/core/database/tables/profiles.dart';

part 'app_database.g.dart';

/// The database on this device. Local data sources query it.
///
/// After changing a table, raise [schemaVersion] and add a migration.
@DriftDatabase(tables: [Profiles])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'meal_mark'));

  @override
  int get schemaVersion => 1;
}
