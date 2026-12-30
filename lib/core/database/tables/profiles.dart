import 'package:drift/drift.dart';

/// Profiles of the users who have signed in on this device.
@DataClassName('ProfileRow')
class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get email => text().nullable()();
  TextColumn get googleName => text().nullable()();
  TextColumn get displayName => text().nullable()();

  /// Whether the API does not have [displayName] yet.
  BoolColumn get isNameUnsent => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
