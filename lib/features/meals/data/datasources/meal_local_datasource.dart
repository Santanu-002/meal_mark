import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

/// Keeps the user's meals and vendors on this device.
class MealLocalDataSource {
  const MealLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<Meal>> watchMeals(String ownerId) =>
      _mealsOf(ownerId).watch().map(_toMeals).distinctLists;

  Future<List<Meal>> getMeals(String ownerId) async =>
      _toMeals(await _mealsOf(ownerId).get());

  JoinedSelectStatement _mealsOf(String ownerId) =>
      _db.select(_db.meals).join([
          innerJoin(_db.mealDays, _db.mealDays.mealId.equalsExp(_db.meals.id)),
        ])
        ..where(_db.meals.ownerId.equals(ownerId))
        ..orderBy([
          OrderingTerm.asc(_db.meals.position),
          OrderingTerm.asc(_db.meals.rowId),
          OrderingTerm.asc(_db.mealDays.weekday),
        ]);

  List<Meal> _toMeals(List<TypedResult> rows) => rows
      .groupBy((row) => row.readTable(_db.meals))
      .entries
      .map((e) => e.key._toEntity(_toDays(e.value)))
      .toList();

  Stream<List<Vendor>> watchVendors(String ownerId) =>
      (_db.select(_db.vendors)
            ..where((row) => row.ownerId.equals(ownerId))
            ..orderBy([(row) => OrderingTerm.asc(row.rowId)]))
          .watch()
          .map((rows) => rows.map((row) => row._toEntity()).toList())
          .distinctLists;

  Future<void> saveMeal(String ownerId, Meal meal) => _db.transaction(() async {
    final saved = await (_db.select(
      _db.meals,
    )..where((row) => row.id.equals(meal.id))).getSingleOrNull();
    final position = saved?.position ?? await _nextPosition(ownerId);
    await _db
        .into(_db.meals)
        .insertOnConflictUpdate(
          MealRow(
            id: meal.id,
            ownerId: ownerId,
            name: meal.name,
            icon: meal.icon.name,
            position: position,
            halfPlates: meal.halfPlates,
            startsOn: meal.startsOn,
            isBlankNotTaken: meal.isBlankNotTaken,
            autoFrom: _latest(meal.autoFrom, saved?.autoFrom),
            autoDelay: meal.autoDelay,
            notifiesWhenMarked: meal.notifiesWhenMarked,
            isArchived: meal.isArchived,
            // A row alone would skip the empty values instead of saving them.
          ).toCompanion(false),
        );
    await _db.batch(
      (batch) => batch.insertAllOnConflictUpdate(_db.mealDays, [
        for (final (index, day) in meal.days.indexed)
          MealDayRow(
            mealId: meal.id,
            weekday: index + 1,
            vendorId: day.vendorId,
            minute: day.minute,
            isOff: day.isOff,
          ).toCompanion(false),
      ]),
    );
  });

  Future<void> saveVendor(String ownerId, Vendor vendor) => _db
      .into(_db.vendors)
      .insertOnConflictUpdate(
        VendorRow(
          id: vendor.id,
          ownerId: ownerId,
          name: vendor.name,
          color: vendor.color.name,
          icon: vendor.icon.name,
          isArchived: vendor.isArchived,
        ),
      );

  Future<void> saveSetup(
    String ownerId, {
    required List<Meal> meals,
    required List<Vendor> vendors,
    List<HolidayRule> rules = const [],
  }) => _db.transaction(() async {
    for (final vendor in vendors) {
      await saveVendor(ownerId, vendor);
    }
    for (final meal in meals) {
      await saveMeal(ownerId, meal);
    }
    for (final rule in rules) {
      await HolidayLocalDataSource(_db).saveRule(ownerId, rule);
    }
  });

  Future<void> reorderMeals(List<String> mealIds) => _db.transaction(() async {
    for (final (position, id) in mealIds.indexed) {
      await (_db.update(_db.meals)..where((row) => row.id.equals(id))).write(
        MealsCompanion(position: Value(position)),
      );
    }
  });

  /// Moves on the [Meal.autoFrom] of each meal, unless the user has turned
  /// automatic marking off.
  Future<void> saveAutoFrom(Map<String, DateTime> autoFrom) =>
      _db.transaction(() async {
        for (final MapEntry(key: mealId, value: from) in autoFrom.entries) {
          await (_db.update(_db.meals)..where(
                (row) => row.id.equals(mealId) & row.autoFrom.isNotNull(),
              ))
              .write(MealsCompanion(autoFrom: Value(from)));
        }
      });

  /// Its own days off go with it.
  Future<void> archiveMeal(String mealId) => _db.transaction(() async {
    await (_db.update(_db.meals)..where((row) => row.id.equals(mealId))).write(
      const MealsCompanion(isArchived: Value(true)),
    );
    await (_db.delete(
      _db.holidayRules,
    )..where((row) => row.mealId.equals(mealId))).go();
  });

  /// Its own days off go with it.
  Future<void> archiveVendor(String vendorId) => _db.transaction(() async {
    await (_db.delete(
      _db.holidayRules,
    )..where((row) => row.vendorId.equals(vendorId))).go();
    final vendor =
        await (_db.update(_db.vendors)..where((row) => row.id.equals(vendorId)))
            .writeReturning(const VendorsCompanion(isArchived: Value(true)));
    // What was changed in advance is still to come.
    await (_db.update(_db.mealMarks)..where(
          (row) =>
              row.vendorId.equals(vendorId) &
              row.status.equals(MarkStatus.planned.name),
        ))
        .write(const MealMarksCompanion(vendorId: Value(null)));
    final ownerId = vendor.single.ownerId;
    for (final meal in await getMeals(ownerId)) {
      await saveMeal(ownerId, meal.withoutVendor(vendorId));
    }
  });

  /// One after the last meal's.
  Future<int> _nextPosition(String ownerId) async {
    final meals = await (_db.select(
      _db.meals,
    )..where((row) => row.ownerId.equals(ownerId))).get();
    return (meals.maxBy((row) => row.position)?.position ?? -1) + 1;
  }

  /// A form that was open for long must not reopen days that are finished.
  /// Null turns automatic marking off.
  static DateTime? _latest(DateTime? from, DateTime? saved) =>
      from != null && saved != null && saved.isAfter(from) ? saved : from;

  /// All seven. One that another phone has not sent yet is off until then.
  List<MealDay> _toDays(List<TypedResult> rows) {
    final days = {
      for (final row in rows.map((row) => row.readTable(_db.mealDays)))
        row.weekday: MealDay(
          vendorId: row.vendorId,
          minute: row.minute,
          isOff: row.isOff,
        ),
    };
    return [
      for (var weekday = 1; weekday <= DateTime.daysPerWeek; weekday++)
        days[weekday] ?? const MealDay(isOff: true),
    ];
  }
}

extension on MealRow {
  Meal _toEntity(List<MealDay> days) => Meal(
    id: id,
    name: name,
    icon: MealIcon.values.byName(icon),
    startsOn: startsOn,
    halfPlates: halfPlates,
    isBlankNotTaken: isBlankNotTaken,
    autoFrom: autoFrom,
    autoDelay: autoDelay,
    notifiesWhenMarked: notifiesWhenMarked,
    days: days,
    isArchived: isArchived,
  );
}

extension on VendorRow {
  Vendor _toEntity() => Vendor(
    id: id,
    name: name,
    color: VendorColor.values.byName(color),
    icon: VendorIcon.values.byName(icon),
    isArchived: isArchived,
  );
}
