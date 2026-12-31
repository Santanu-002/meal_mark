import 'package:drift/drift.dart';

/// The pictures of those who have used this device. An account has its own copy,
/// but only if it syncs.
@DataClassName('ProfilePictureRow')
class ProfilePictures extends Table {
  TextColumn get ownerId => text()();

  /// Null once the user has removed it, until the account knows.
  BlobColumn get bytes => blob().nullable()();

  /// Whether the user changed it since the account last had it.
  BoolColumn get isUnsent => boolean()();

  /// Which of the account's pictures it is. Null if it was never there.
  TextColumn get version => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {ownerId};
}
