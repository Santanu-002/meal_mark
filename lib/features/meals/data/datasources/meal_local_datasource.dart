import 'package:dartx/dartx.dart';
import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/app_database.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

/// Keeps the user's meals and vendors on this device.
class MealLocalDataSource {
  const MealLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<Meal>> watchMeals(String ownerId) =>
      _mealsOf(ownerId).watch().map(_toMeals);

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
      .map((e) => e.key._toEntity(e.value.map(_toDay).toList()))
      .toList();

  Stream<List<Vendor>> watchVendors(String ownerId) =>
      (_db.select(_db.vendors)
            ..where((row) => row.ownerId.equals(ownerId))
            ..orderBy([(row) => OrderingTerm.asc(row.rowId)]))
          .watch()
          .map((rows) => rows.map((row) => row._toEntity()).toList());

  Future<void> saveMeal(String ownerId, Meal meal) => _db.transaction(() async {
    final position = await _positionOf(ownerId, meal.id);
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
            isArchived: meal.isArchived,
          ),
        );
    for (final (index, day) in meal.days.indexed) {
      await _db
          .into(_db.mealDays)
          .insertOnConflictUpdate(
            MealDayRow(
              mealId: meal.id,
              weekday: index + 1,
              vendorId: day.vendorId,
              minute: day.minute,
              isOff: day.isOff,
              // A row alone would skip the empty values instead of saving them.
            ).toCompanion(false),
          );
    }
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
  }) => _db.transaction(() async {
    for (final vendor in vendors) {
      await saveVendor(ownerId, vendor);
    }
    for (final meal in meals) {
      await saveMeal(ownerId, meal);
    }
  });

  Future<void> reorderMeals(List<String> mealIds) => _db.transaction(() async {
    for (final (position, id) in mealIds.indexed) {
      await (_db.update(_db.meals)..where((row) => row.id.equals(id))).write(
        MealsCompanion(position: Value(position)),
      );
    }
  });

  Future<void> archiveMeal(String mealId) =>
      (_db.update(_db.meals)..where((row) => row.id.equals(mealId))).write(
        const MealsCompanion(isArchived: Value(true)),
      );

  Future<void> archiveVendor(String vendorId) => _db.transaction(() async {
    final vendor =
        await (_db.update(_db.vendors)..where((row) => row.id.equals(vendorId)))
            .writeReturning(const VendorsCompanion(isArchived: Value(true)));
    final ownerId = vendor.single.ownerId;
    for (final meal in _toMeals(await _mealsOf(ownerId).get())) {
      await saveMeal(ownerId, meal.withoutVendor(vendorId));
    }
  });

  /// Its current position, or one after the last meal's.
  Future<int> _positionOf(String ownerId, String mealId) async {
    final meals = await (_db.select(
      _db.meals,
    )..where((row) => row.ownerId.equals(ownerId))).get();
    final saved = meals.firstOrNullWhere((row) => row.id == mealId);
    if (saved != null) return saved.position;
    return (meals.maxBy((row) => row.position)?.position ?? -1) + 1;
  }

  MealDay _toDay(TypedResult row) {
    final day = row.readTable(_db.mealDays);
    return MealDay(
      vendorId: day.vendorId,
      minute: day.minute,
      isOff: day.isOff,
    );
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
