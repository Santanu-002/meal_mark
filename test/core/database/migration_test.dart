import 'package:drift/drift.dart';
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
}
