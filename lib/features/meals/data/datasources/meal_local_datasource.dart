import 'package:meal_mark/core/database/rows.dart';
import 'package:meal_mark/core/extensions/stream_extensions.dart';
import 'package:meal_mark/core/services/database/holiday_db_service.dart';
import 'package:meal_mark/core/services/database/mark_db_service.dart';
import 'package:meal_mark/core/services/database/meal_db_service.dart';
import 'package:meal_mark/core/services/database/vendor_db_service.dart';
import 'package:meal_mark/features/meals/data/datasources/holiday_local_datasource.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_mark.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

/// Keeps the user's meals and vendors on this device.
class MealLocalDataSource {
  const MealLocalDataSource(
    this._meals,
    this._vendors,
    this._holidays,
    this._marks,
  );

  final MealDbService _meals;
  final VendorDbService _vendors;
  final HolidayDbService _holidays;
  final MarkDbService _marks;

  Stream<List<Meal>> watchMeals(String ownerId) =>
      _meals.watch(ownerId).map(_toMeals).distinctLists;

  Future<List<Meal>> getMeals(String ownerId) async =>
      _toMeals(await _meals.getAll(ownerId));

  static List<Meal> _toMeals(List<MealWithDays> meals) => [
    for (final (:meal, :days) in meals) meal._toEntity(_toDays(days)),
  ];

  Stream<List<Vendor>> watchVendors(String ownerId) => _vendors
      .watch(ownerId)
      .map((rows) => [for (final row in rows) row._toEntity()])
      .distinctLists;

  Future<void> saveMeal(String ownerId, Meal meal) =>
      _meals.transaction(() async {
        final saved = await _meals.find(meal.id);
        await _meals.save(
          MealRow(
            id: meal.id,
            ownerId: ownerId,
            name: meal.name,
            icon: meal.icon.name,
            color: meal.color?.name,
            position: saved?.position ?? await _nextPosition(ownerId),
            halfPlates: meal.halfPlates,
            startsOn: meal.startsOn,
            isBlankNotTaken: meal.isBlankNotTaken,
            autoFrom: _latest(meal.autoFrom, saved?.autoFrom),
            autoDelay: meal.autoDelay,
            notifiesWhenMarked: meal.notifiesWhenMarked,
            isArchived: meal.isArchived,
          ),
          [
            for (final (index, day) in meal.days.indexed)
              MealDayRow(
                mealId: meal.id,
                weekday: index + 1,
                vendorId: day.vendorId,
                minute: day.minute,
                isOff: day.isOff,
              ),
          ],
        );
      });

  Future<void> saveVendor(String ownerId, Vendor vendor) => _vendors.save(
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
  }) => _meals.transaction(() async {
    for (final vendor in vendors) {
      await saveVendor(ownerId, vendor);
    }
    for (final meal in meals) {
      await saveMeal(ownerId, meal);
    }
    for (final rule in rules) {
      await HolidayLocalDataSource(_holidays).saveRule(ownerId, rule);
    }
  });

  Future<void> reorderMeals(List<String> mealIds) => _meals.reorder(mealIds);

  /// Moves on the [Meal.autoFrom] of each meal, unless the user has turned
  /// automatic marking off.
  Future<void> saveAutoFrom(Map<String, DateTime> autoFrom) =>
      _meals.saveAutoFrom(autoFrom);

  /// Its own days off go with it.
  Future<void> archiveMeal(String mealId) => _meals.transaction(() async {
    await _meals.archive(mealId);
    await _holidays.removeOfMeal(mealId);
  });

  /// Its own days off go with it.
  Future<void> archiveVendor(String vendorId) => _meals.transaction(() async {
    await _holidays.removeOfVendor(vendorId);
    final VendorRow(:ownerId) = await _vendors.archive(vendorId);
    // What was changed in advance is still to come.
    await _marks.forgetVendor(vendorId, status: MarkStatus.planned.name);
    for (final meal in await getMeals(ownerId)) {
      await saveMeal(ownerId, meal.withoutVendor(vendorId));
    }
  });

  /// One after the last meal's.
  Future<int> _nextPosition(String ownerId) async =>
      (await _meals.getLastPosition(ownerId) ?? -1) + 1;

  /// A form that was open for long must not reopen days that are finished.
  /// Null turns automatic marking off.
  static DateTime? _latest(DateTime? from, DateTime? saved) =>
      from != null && saved != null && saved.isAfter(from) ? saved : from;

  /// All seven. One that another phone has not sent yet is off until then.
  static List<MealDay> _toDays(List<MealDayRow> rows) {
    final days = {
      for (final row in rows)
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
    color: color == null ? null : LabelColor.values.byName(color!),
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
    color: LabelColor.values.byName(color),
    icon: VendorIcon.values.byName(icon),
    isArchived: isArchived,
  );
}
