import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:fpdart/fpdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/database/sync/sync_table.dart';
import 'package:meal_mark/core/error/result.dart';
import 'package:meal_mark/core/services/preferences/app_preferences.dart';
import 'package:meal_mark/features/meals/data/datasources/guest_meals_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/mark_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_local_datasource.dart';
import 'package:meal_mark/features/meals/data/datasources/meal_settings_local_datasource.dart';
import 'package:meal_mark/features/meals/data/repositories/guest_meals_repository_impl.dart';
import 'package:meal_mark/features/meals/data/repositories/mark_repository_impl.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_account_local_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_rows_local_datasource.dart';
import 'package:meal_mark/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:meal_mark/features/sync/domain/entities/sync_run.dart';

const asha = 'asha';

/// A mark of a meal from [Phone.addMeal].
MealMark markOf(String mealId, int day) => MealMark(
  mealId: mealId,
  date: DateTime.utc(2027).add(Duration(days: day)),
  status: MarkStatus.eaten,
  halfPlates: 2,
  vendorId: '$mealId vendor',
);

/// A phone with its own database, on which Asha is signed in.
class Phone {
  Phone._(SyncRemoteDataSource server, this.preferences, this.database) {
    // Each phone has its own.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    marks = MarkRepositoryImpl(markSource, meals, holidays);
    guest = GuestMealsRepositoryImpl(
      GuestMealsLocalDataSource(database),
      MealSettingsLocalDataSource(preferences),
    );
    sync = SyncRepositoryImpl(
      server,
      SyncAccountLocalDataSource(database, preferences),
      SyncRowsLocalDataSource(database),
      marks,
      guest,
    );
  }

  /// Two with the same [file] are the app and the job of one phone.
  static Future<Phone> create(SyncRemoteDataSource server, {File? file}) async {
    SharedPreferences.setMockInitialValues({});
    return Phone._(
      server,
      AppPreferences(await SharedPreferences.getInstance()),
      AppDatabase(
        file == null
            ? NativeDatabase.memory()
            : NativeDatabase.createInBackground(
                file,
                setup: (database) =>
                    database.execute('PRAGMA busy_timeout = 10000'),
              ),
      ),
    );
  }

  final AppPreferences preferences;

  final AppDatabase database;
  late final markSource = MarkLocalDataSource(database);
  late final meals = MealLocalDataSource(database);
  late final holidays = HolidayLocalDataSource(database);
  late final MarkRepositoryImpl marks;
  late final GuestMealsRepositoryImpl guest;
  late final SyncRepositoryImpl sync;

  Future<Result<Unit>> syncNow({
    SyncCause cause = SyncCause.byHand,
    int attempt = 1,
    Future<void>? cancelled,
  }) => sync.sync(
    asha,
    cause,
    askedAt: DateTime.now(),
    attempt: attempt,
    cancelled: cancelled ?? Completer<void>().future,
  );

  Future<void> run(String sql, [List<Object?> arguments = const []]) =>
      database.customStatement(sql, arguments);

  /// Adds a meal with a vendor and a payment, and [days] marked since the first
  /// of January.
  Future<void> addMeal(
    String name, {
    required String owner,
    int days = 1,
  }) async {
    await run(
      'INSERT INTO vendors (id, owner_id, name, color, icon) '
      "VALUES ('$name vendor', '$owner', 'Sharma', 'red', 'home')",
    );
    await run(
      'INSERT INTO meals (id, owner_id, name, icon, position, half_plates, '
      'starts_on, is_blank_not_taken) '
      "VALUES ('$name', '$owner', '$name', 'lunch', 0, 2, '2027-01-01', 0)",
    );
    await run(
      'INSERT INTO meal_days (meal_id, weekday, vendor_id, minute, is_off) '
      "VALUES ('$name', 1, '$name vendor', 60, 0)",
    );
    await run(
      'INSERT INTO vendor_entries (id, vendor_id, kind, amount_paise, date) '
      "VALUES ('$name paid', '$name vendor', 'payment', 100, '2027-01-01')",
    );
    for (var day = 0; day < days; day++) {
      await marks.saveMarks([markOf(name, day)]);
    }
  }

  Future<int> waiting() async =>
      (await sync.watchStatus(asha).first)?.waiting ?? 0;

  /// Every synced row, to compare phones.
  Future<Map<String, List<String>>> contents() async => {
    for (final table in database.syncTables)
      table.kind: [
        for (final row
            in await database
                .customSelect(
                  'SELECT * FROM ${table.kind} '
                  'ORDER BY ${table.keyColumns.join(', ')}',
                )
                .get())
          '${row.data}',
      ],
  };
}
