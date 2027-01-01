import 'package:drift/drift.dart';

import 'package:meal_mark/core/database/converters/date_converter.dart';

@DataClassName('MealRow')
class Meals extends Table {
  TextColumn get id => text()();

  /// A user ID, or the guest's.
  TextColumn get ownerId => text()();
  TextColumn get name => text()();
  TextColumn get icon => text()();
  IntColumn get position => integer()();
  IntColumn get halfPlates => integer()();
  TextColumn get startsOn => text().map(const DateConverter())();
  BoolColumn get isBlankNotTaken => boolean()();

  /// Marked automatically from here on. Null if the user marks it.
  DateTimeColumn get autoFrom => dateTime().nullable()();

  /// Minutes between the meal and its automatic mark.
  IntColumn get autoDelay => integer().withDefault(const Constant(30))();

  /// Tells the user once it is marked automatically.
  BoolColumn get notifiesWhenMarked =>
      boolean().withDefault(const Constant(false))();

  /// Null if the app chooses it.
  TextColumn get color => text().nullable()();

  /// Kept for past marks, and hidden everywhere else.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
