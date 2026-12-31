import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';
import 'package:meal_mark/core/database/tables/holiday_rules.dart';
import 'package:meal_mark/core/database/tables/mark_history.dart';
import 'package:meal_mark/core/database/tables/meal_days.dart';
import 'package:meal_mark/core/database/tables/meal_marks.dart';
import 'package:meal_mark/core/database/tables/meals.dart';
import 'package:meal_mark/core/database/tables/profiles.dart';
import 'package:meal_mark/core/database/tables/vendors.dart';

part 'app_database.g.dart';

/// The database on this device. Local data sources query it.
///
/// After changing a table, raise [schemaVersion] and add a migration.
@DriftDatabase(
  tables: [
    Profiles,
    Vendors,
    Meals,
    MealDays,
    MealMarks,
    MarkHistory,
    HolidayRules,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'meal_mark'));

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(vendors);
        await migrator.createTable(meals);
        await migrator.createTable(mealDays);
        await migrator.createTable(mealMarks);
        await migrator.createTable(markHistory);
        await migrator.createTable(holidayRules);
        await migrator.createIndex(markHistoryMealDate);
        return;
      }
      if (from < 3) await migrator.addColumn(mealDays, mealDays.minute);
      if (from < 4) {
        await migrator.addColumn(meals, meals.autoFrom);
        await migrator.addColumn(meals, meals.autoDelay);
        await migrator.addColumn(mealMarks, mealMarks.minute);
        await migrator.addColumn(mealMarks, mealMarks.isAutomatic);
        await migrator.addColumn(markHistory, markHistory.minute);
        await migrator.addColumn(markHistory, markHistory.isAutomatic);
        await migrator.createTable(holidayRules);
      }
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );
}
