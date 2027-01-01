import 'package:flutter/foundation.dart' show protected;

import 'package:meal_mark/core/database/app_database.dart';

/// The only way to the database. Each service holds the queries of one topic,
/// and takes and returns rows. What they mean is up to the data sources.
abstract class DbService {
  const DbService(this.db);

  @protected
  final AppDatabase db;

  /// Saves all of [action] or nothing, also what it does with other services.
  Future<T> transaction<T>(Future<T> Function() action) =>
      db.transaction(action);
}
