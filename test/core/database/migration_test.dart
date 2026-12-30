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

  test('version 2 keeps the days of its meals', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(
            'CREATE TABLE meal_days (meal_id TEXT NOT NULL, '
            'weekday INTEGER NOT NULL, vendor_id TEXT, '
            'is_off INTEGER NOT NULL, PRIMARY KEY (meal_id, weekday))',
          )
          ..execute("INSERT INTO meal_days VALUES ('lunch', 1, 'sharma', 0)")
          ..execute('PRAGMA user_version = 2'),
      ),
    );
    addTearDown(database.close);

    final day = await database.select(database.mealDays).getSingle();
    expect(day.vendorId, 'sharma');
    expect(day.minute, isNull);
  });
}
