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

  /// Kept for past marks, and hidden everywhere else.
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
