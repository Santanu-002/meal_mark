import 'package:meal_mark/core/services/database/meal_db_service.dart';
import 'package:meal_mark/core/services/database/sync_queue_db_service.dart';
import 'package:meal_mark/core/services/database/sync_table_db_service.dart';

/// Changes who owns the meals, vendors and days off on this device. Their marks and
/// history go with them.
class GuestMealsLocalDataSource {
  const GuestMealsLocalDataSource(this._meals, this._tables, this._queue);

  final MealDbService _meals;
  final SyncTableDbService _tables;
  final SyncQueueDbService _queue;

  Stream<bool> watchHasMeals(String ownerId) =>
      _meals.watchActive(ownerId).map((meals) => meals.isNotEmpty);

  Future<Set<String>> getMealIds(String ownerId) async => {
    for (final meal in await _meals.getActive(ownerId)) meal.id,
  };

  /// Also of the meals that were removed.
  Future<Set<String>> getAllMealIds(String ownerId) async => {
    for (final (:meal, days: _) in await _meals.getAll(ownerId)) meal.id,
  };

  Future<void> move({required String from, required String to}) =>
      _tables.transaction(() async {
        await _tables.moveAll(from: from, to: to);
        await _queue.queueAgain(to);
      });

  /// Deletes everything [to] has first.
  Future<void> replace({required String from, required String to}) =>
      _tables.transaction(() async {
        await delete(to);
        await move(from: from, to: to);
      });

  /// Deletes everything [ownerId] has, with its marks, history and payments. If
  /// they sync, the server and their other phones delete it too.
  Future<void> delete(String ownerId) => _tables.deleteAll(ownerId);
}
