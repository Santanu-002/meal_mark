// ignore_for_file: type=lint
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meal_mark/core/database/app_database.dart';

import 'perf.dart';

void main() {
  test('seed', () async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    Directory(outDir).createSync(recursive: true);
    for (final MapEntry(key: size, value: days) in sizes.entries) {
      final file = File(fileOf(size));
      for (final s in ['', '-wal', '-shm']) {
        final f = File('${file.path}$s');
        if (f.existsSync()) f.deleteSync();
      }
      final db = AppDatabase(NativeDatabase(file));
      await seed(db, days);
      final counts = <String>[];
      for (final table in db.allTables) {
        final row = await db
            .customSelect('SELECT count(*) c FROM ${table.actualTableName}')
            .getSingle();
        counts.add('${table.actualTableName} ${row.data['c']}');
      }
      await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
      print('$size: ${file.lengthSync() ~/ 1024} KB  ${counts.join(', ')}');
      print(
        (await db.customSelect('SELECT sqlite_version() v').getSingle()).data,
      );
      await db.close();
    }
  }, timeout: const Timeout(Duration(minutes: 3)));
}
