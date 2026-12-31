import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meal_mark/core/database/app_database.dart';

void main() {
  test('version 1 keeps its profiles and gains the meal tables', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(
            'CREATE TABLE profiles (id TEXT NOT NULL PRIMARY KEY, email TEXT, '
            'display_name TEXT, is_name_unsent INTEGER NOT NULL DEFAULT 0)',
          )
          ..execute("INSERT INTO profiles VALUES ('1', NULL, 'Asha', 0)")
          ..execute('PRAGMA user_version = 1'),
      ),
    );
    addTearDown(database.close);

    final profile = await database.select(database.profiles).getSingle();
    expect(profile.displayName, 'Asha');
    for (final table in database.allTables) {
      await database.select(table as TableInfo<Table, dynamic>).get();
    }
  });

  test('version 2 keeps its meals and marks, all marked by hand', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(
            'CREATE TABLE meal_days (meal_id TEXT NOT NULL, '
            'weekday INTEGER NOT NULL, vendor_id TEXT, '
            'is_off INTEGER NOT NULL, PRIMARY KEY (meal_id, weekday))',
          )
          ..execute("INSERT INTO meal_days VALUES ('lunch', 1, 'sharma', 0)")
          ..execute(
            'CREATE TABLE meals (id TEXT NOT NULL PRIMARY KEY, '
            'owner_id TEXT NOT NULL, name TEXT NOT NULL, icon TEXT NOT NULL, '
            'position INTEGER NOT NULL, half_plates INTEGER NOT NULL, '
            'starts_on TEXT NOT NULL, is_blank_not_taken INTEGER NOT NULL, '
            'is_archived INTEGER NOT NULL DEFAULT 0)',
          )
          ..execute(
            'CREATE TABLE meal_marks (meal_id TEXT NOT NULL, '
            'date TEXT NOT NULL, status TEXT NOT NULL, vendor_id TEXT, '
            'half_plates INTEGER NOT NULL, PRIMARY KEY (meal_id, date))',
          )
          ..execute(
            'CREATE TABLE mark_history (id TEXT NOT NULL PRIMARY KEY, '
            'meal_id TEXT NOT NULL, date TEXT NOT NULL, '
            'changed_at INTEGER NOT NULL, status TEXT NOT NULL, '
            'vendor_id TEXT, half_plates INTEGER NOT NULL, reason TEXT, '
            'note TEXT)',
          )
          ..execute(
            "INSERT INTO meals VALUES ('lunch', '1', 'Lunch', 'lunch', 0, 2, "
            "'2026-12-30', 1, 0)",
          )
          ..execute(
            "INSERT INTO meal_marks VALUES "
            "('lunch', '2026-12-30', 'eaten', NULL, 2)",
          )
          ..execute('PRAGMA user_version = 2'),
      ),
    );
    addTearDown(database.close);

    final day = await database.select(database.mealDays).getSingle();
    expect(day.vendorId, 'sharma');
    expect(day.minute, isNull);
    final meal = await database.select(database.meals).getSingle();
    expect(meal.autoFrom, isNull);
    final mark = await database.select(database.mealMarks).getSingle();
    expect(mark.isAutomatic, isFalse);
    expect(await database.select(database.holidayRules).get(), isEmpty);
  });
}
