import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:meal_mark/core/database/app_database.steps.dart';
import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/sync/sync_triggers.dart';
import 'package:meal_mark/core/database/tables/holiday_rules.dart';
import 'package:meal_mark/core/database/tables/mark_history.dart';
import 'package:meal_mark/core/database/tables/meal_days.dart';
import 'package:meal_mark/core/database/tables/meal_marks.dart';
import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/past_bill_plans.dart';
import 'package:meal_mark/core/database/tables/payment_terms.dart';
import 'package:meal_mark/core/database/tables/profile_pictures.dart';
import 'package:meal_mark/core/database/tables/profiles.dart';
import 'package:meal_mark/core/database/tables/sync_accounts.dart';
import 'package:meal_mark/core/database/tables/sync_rows.dart';
import 'package:meal_mark/core/database/tables/sync_runs.dart';
import 'package:meal_mark/core/database/tables/vendor_entries.dart';
import 'package:meal_mark/core/database/tables/vendor_prices.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

part 'app_database.g.dart';

/// The database on this device: its connection, tables and migrations. Only the
/// services in `core/services/database/` query it.
///
/// A new table has to be in `syncTables`, or in the test's list of those that
/// stay on the phone.
///
/// After changing a table, raise [schemaVersion], run
/// `dart run drift_dev make-migrations` and add a step to [_upgrade]. Never
/// change an earlier step: phones are still on those versions.
@DriftDatabase(
  tables: [
    Profiles,
    ProfilePictures,
    Vendors,
    Meals,
    MealDays,
    MealMarks,
    MarkHistory,
    HolidayRules,
    VendorPrices,
    PaymentTermsTable,
    PastBillPlans,
    VendorEntries,
    SyncAccounts,
    SyncRows,
    SyncRuns,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  /// A sync in the background has its own connection. Each waits this long
  /// while the other saves.
  static const _lockPatience = Duration(seconds: 10);

  static QueryExecutor _open() => driftDatabase(
    name: 'meal_mark',
    native: DriftNativeOptions(
      setup: (database) => database.execute(
        'PRAGMA busy_timeout = ${_lockPatience.inMilliseconds}',
      ),
    ),
  );

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    // All or nothing, so that closing the app halfway leaves the old version.
    onUpgrade: (migrator, from, to) =>
        transaction(() => _upgrade(migrator, from, to)),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      // Saves faster, with fewer writes to the phone's storage.
      await customStatement('PRAGMA journal_mode = WAL');
      // Tests also open older versions, without all the tables.
      if (details.versionNow == schemaVersion) await watchSyncTables();
    },
  );

  static final OnUpgrade _upgrade = stepByStep(
    from1To2: (migrator, schema) async {
      // The first builds of version 1 also had a `google_name`.
      await migrator.alterTable(TableMigration(schema.profiles));
      await migrator.createTable(schema.vendors);
      await migrator.createTable(schema.meals);
      await migrator.createTable(schema.mealDays);
      await migrator.createTable(schema.mealMarks);
      await migrator.createTable(schema.markHistory);
      await migrator.createIndex(schema.markHistoryMealDate);
    },
    from2To3: (migrator, schema) =>
        migrator.addColumn(schema.mealDays, schema.mealDays.minute),
    from3To4: (migrator, schema) async {
      final Schema4(:meals, :mealMarks, :markHistory) = schema;
      await migrator.addColumn(meals, meals.autoFrom);
      await migrator.addColumn(meals, meals.autoDelay);
      await migrator.addColumn(mealMarks, mealMarks.minute);
      await migrator.addColumn(mealMarks, mealMarks.isAutomatic);
      await migrator.addColumn(markHistory, markHistory.minute);
      await migrator.addColumn(markHistory, markHistory.isAutomatic);
      await migrator.createTable(schema.holidayRules);
    },
    from4To5: (migrator, schema) async {
      final Schema5(:mealMarks, :markHistory) = schema;
      await migrator.addColumn(mealMarks, mealMarks.pricePaise);
      await migrator.addColumn(mealMarks, mealMarks.isCharged);
      await migrator.addColumn(markHistory, markHistory.pricePaise);
      await migrator.addColumn(markHistory, markHistory.isCharged);
      await migrator.createTable(schema.vendorPrices);
      await migrator.createTable(schema.paymentTerms);
      await migrator.createTable(schema.vendorEntries);
    },
    from5To6: (migrator, schema) async {
      final Schema6(:vendorPrices) = schema;
      await migrator.addColumn(vendorPrices, vendorPrices.weekday);
      await migrator.addColumn(vendorPrices, vendorPrices.endsOn);
      await migrator.addColumn(vendorPrices, vendorPrices.dish);
    },
    from6To7: (migrator, schema) => migrator.createTable(schema.pastBillPlans),
    from7To8: (migrator, schema) =>
        migrator.addColumn(schema.meals, schema.meals.notifiesWhenMarked),
    from8To9: (migrator, schema) async {
      await migrator.createTable(schema.syncAccounts);
      await migrator.createTable(schema.syncRows);
      await migrator.createIndex(schema.syncRowsChangeNumber);
      await migrator.createTable(schema.syncRuns);
    },
    from9To10: (migrator, schema) =>
        migrator.createTable(schema.profilePictures),
    from10To11: (migrator, schema) =>
        migrator.addColumn(schema.meals, schema.meals.color),
  );
}
