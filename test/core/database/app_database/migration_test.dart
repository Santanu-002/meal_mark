import 'package:drift/drift.dart' hide isNull;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';

import 'generated/schema.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final verifier = SchemaVerifier(GeneratedHelper());

  /// Opens a database saved by [version] of the app, with [rows] in it.
  Future<AppDatabase> openFrom(int version, List<String> rows) async {
    final schema = await verifier.schemaAt(version);
    rows.forEach(schema.rawDatabase.execute);
    final database = AppDatabase(schema.newConnection());
    addTearDown(database.close);
    return database;
  }

  const versions = GeneratedHelper.versions;
  for (final from in versions) {
    for (final to in versions.where((version) => version > from)) {
      test('version $from becomes exactly version $to', () async {
        final database = await openFrom(from, []);
        await verifier.migrateAndValidate(database, to);
      });
    }
  }

  test('the latest version has its structure saved', () async {
    final database = await openFrom(versions.last, []);
    expect(database.schemaVersion, versions.last);
    await verifier.migrateAndValidate(database, versions.last);
  });

  test('version 1 keeps its profiles', () async {
    final database = await openFrom(1, [
      'INSERT INTO profiles (id, display_name, is_name_unsent) '
          "VALUES ('1', 'Asha', 1)",
    ]);

    final profile = await database.select(database.profiles).getSingle();
    expect(profile.displayName, 'Asha');
    expect(profile.isNameUnsent, isTrue);
  });

  const version2Rows = [
    "INSERT INTO vendors VALUES ('sharma', '1', 'Sharma', 'teal', 'store', 0)",
    'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, '
        'starts_on, is_blank_not_taken) '
        "VALUES ('lunch', '1', 'Lunch', 'lunch', 0, 2, '2026-12-30', 1)",
    'INSERT INTO meal_days (meal_id, weekday, vendor_id, is_off) '
        "VALUES ('lunch', 1, 'sharma', 0)",
    'INSERT INTO meal_marks (meal_id, date, status, vendor_id, half_plates) '
        "VALUES ('lunch', '2026-12-30', 'eaten', 'sharma', 3)",
    'INSERT INTO mark_history '
        '(id, meal_id, date, changed_at, status, vendor_id, half_plates) '
        "VALUES ('h', 'lunch', '2026-12-30', 0, 'eaten', 'sharma', 3)",
  ];

  test('version 2 keeps its meals and marks, all marked by hand', () async {
    final database = await openFrom(2, version2Rows);

    final day = await database.select(database.mealDays).getSingle();
    expect(day.vendorId, 'sharma');
    expect(day.minute, isNull);
    final meal = await database.select(database.meals).getSingle();
    expect(meal.autoFrom, isNull);
    expect(meal.autoDelay, 30);
    final mark = await database.select(database.mealMarks).getSingle();
    expect(mark.halfPlates, 3);
    expect(mark.isAutomatic, isFalse);
    final change = await database.select(database.markHistory).getSingle();
    expect(change.isAutomatic, isFalse);
    final broken = database.customSelect('PRAGMA foreign_key_check');
    expect(await broken.get(), isEmpty);
  });

  test('version 4 keeps its marks, without a price', () async {
    final database = await openFrom(4, [
      ...version2Rows,
      'UPDATE meal_marks SET minute = 780, is_automatic = 1',
    ]);

    final mark = await database.select(database.mealMarks).getSingle();
    expect(mark.minute, 780);
    expect(mark.isAutomatic, isTrue);
    expect(mark.pricePaise, isNull);
    expect(mark.isCharged, isFalse);
    final change = await database.select(database.markHistory).getSingle();
    expect(change.isCharged, isFalse);
  });

  test(
    'version 5 keeps its prices, for every day and without an end',
    () async {
      final database = await openFrom(5, [
        version2Rows.first,
        'INSERT INTO vendor_prices (id, vendor_id, starts_on, price_paise) '
            "VALUES ('p', 'sharma', '2026-12-30', 8000)",
      ]);

      final price = await database.select(database.vendorPrices).getSingle();
      expect(price.pricePaise, 8000);
      expect(price.startsOn, DateTime.utc(2026, 12, 30));
      expect(price.weekday, isNull);
      expect(price.endsOn, isNull);
      expect(price.dish, isNull);
    },
  );

  test('version 6 keeps how vendors are paid, with no earlier plan', () async {
    final database = await openFrom(6, [
      version2Rows.first,
      'INSERT INTO payment_terms (vendor_id, charging, pays_in_advance, '
          'cycle, bill_from, cycle_days, count_from, fixed_from) '
          "VALUES ('sharma', 'perPlate', 0, 'monthly', '2026-12-01', 15, "
          "'2026-12-30', '2026-12-01')",
    ]);

    final terms = await database.select(database.paymentTermsTable).getSingle();
    expect(terms.cycle, 'monthly');
    expect(terms.billFrom, DateTime.utc(2026, 12));
    expect(await database.select(database.pastBillPlans).get(), isEmpty);
  });

  test('version 7 keeps its automatic meals, without notifying', () async {
    final database = await openFrom(7, [
      ...version2Rows,
      'UPDATE meals SET auto_from = 1798569000, auto_delay = 60',
    ]);

    final meal = await database.select(database.meals).getSingle();
    expect(meal.name, 'Lunch');
    expect(meal.autoFrom!.millisecondsSinceEpoch, 1798569000 * 1000);
    expect(meal.autoDelay, 60);
    expect(meal.notifiesWhenMarked, isFalse);
  });

  test('version 8 keeps its meals and marks, and syncs nobody yet', () async {
    final database = await openFrom(8, [
      ...version2Rows,
      'UPDATE meals SET notifies_when_marked = 1',
    ]);

    final meal = await database.select(database.meals).getSingle();
    expect(meal.name, 'Lunch');
    expect(meal.notifiesWhenMarked, isTrue);
    expect(await database.select(database.mealMarks).get(), hasLength(1));
    expect(await database.select(database.syncAccounts).get(), isEmpty);
    expect(await database.select(database.syncRows).get(), isEmpty);
  });

  test('version 9 keeps its profiles, without a picture', () async {
    final database = await openFrom(9, [
      'INSERT INTO profiles (id, email, display_name, is_name_unsent) '
          "VALUES ('1', 'asha@example.com', 'Asha', 1)",
      ...version2Rows.take(1),
      "INSERT INTO sync_accounts VALUES ('1', 1, 'daily', 7, NULL, NULL)",
    ]);

    final profile = await database.select(database.profiles).getSingle();
    expect(profile.displayName, 'Asha');
    expect(profile.email, 'asha@example.com');
    expect(profile.isNameUnsent, isTrue);
    expect(await database.select(database.vendors).get(), hasLength(1));
    final account = await database.select(database.syncAccounts).getSingle();
    expect(account.revision, 7);
    expect(await database.select(database.profilePictures).get(), isEmpty);
  });

  test('version 10 keeps its meals, in the colors the app chooses', () async {
    final database = await openFrom(10, [
      ...version2Rows,
      'UPDATE meals SET auto_from = 1798569000, auto_delay = 60',
      "INSERT INTO sync_accounts VALUES ('1', 1, 'daily', 7, NULL, NULL)",
    ]);

    final meal = await database.select(database.meals).getSingle();
    expect(meal.name, 'Lunch');
    expect(meal.autoDelay, 60);
    expect(meal.color, isNull);
    expect(await database.select(database.mealMarks).get(), hasLength(1));
    final account = await database.select(database.syncAccounts).getSingle();
    expect(account.revision, 7);
  });

  test('an upgrade that fails changes nothing', () async {
    final schema = await verifier.schemaAt(3);
    version2Rows.forEach(schema.rawDatabase.execute);
    // Makes one of the last changes fail.
    schema.rawDatabase.execute(
      'ALTER TABLE mark_history ADD COLUMN is_automatic INTEGER',
    );
    final database = AppDatabase(schema.newConnection());
    addTearDown(database.close);

    await expectLater(database.select(database.meals).get(), throwsException);
    final columns = schema.rawDatabase
        .select('PRAGMA table_info(meals)')
        .map((column) => column['name']);
    expect(columns, isNot(contains('auto_from')));
    expect(schema.rawDatabase.select('SELECT * FROM meals'), hasLength(1));
  });
}
