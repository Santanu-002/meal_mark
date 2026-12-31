import 'package:meal_mark/core/common/mixins/base_remote_datasource.dart';
import 'package:meal_mark/core/error/app_exception.dart';
import 'package:meal_mark/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';

/// One account on the server, with the same rules as the backend's
/// `sync_conflicts.py`.
class FakeSyncServer with BaseRemoteDataSource implements SyncRemoteDataSource {
  int pageSize = 500;

  /// Null until a phone starts a copy.
  Map<SyncKey, SyncedRowModel>? rows;
  var _revision = 0;

  /// Called before each request, such as to fail.
  Future<void> Function(String request)? before;

  /// Called after a request has worked, such as to lose its answer.
  Future<void> Function(String request)? after;

  /// Keys the server does not accept.
  final refused = <String>{};
  final requests = <String>[];

  @override
  int get formatVersion => 9;

  Future<T> _answer<T>(String request, T Function() action) async {
    requests.add(request);
    await before?.call(request);
    final result = action();
    await after?.call(request);
    return result;
  }

  @override
  Future<void> start({required Future<void> cancelled}) =>
      _answer('start', () => rows ??= {});

  @override
  Future<ChangesPageModel> pull(
    int revision, {
    required Future<void> cancelled,
  }) => _answer('pull', () {
    final rows = this.rows;
    if (rows == null) throw const NotFoundException('Not found');
    final news = rows.values.where((row) => row.revision > revision).toList()
      ..sort((a, b) => a.revision.compareTo(b.revision));
    return ChangesPageModel(
      rows: news.take(pageSize).map(_overTheWire).toList(),
      hasMore: news.length > pageSize,
      revision: _revision,
    );
  });

  @override
  Future<List<SyncedRowModel>> push(
    List<SyncChangeModel> changes, {
    required Future<void> cancelled,
  }) => _answer('push', () {
    final fields = {
      for (final (index, change) in changes.indexed)
        if (refused.contains(change.key))
          'body.changes.$index.data': 'Too long',
    };
    if (fields.isNotEmpty) {
      throw ValidationException('Invalid request', fields: fields);
    }
    return [for (final change in changes) _overTheWire(_save(change))];
  });

  SyncedRowModel _save(SyncChangeModel change) {
    final saved = rows![change.syncKey];
    if (saved != null &&
        ('${saved.data}' == '${change.data}' || !_wins(change, saved))) {
      return saved;
    }
    return rows![change.syncKey] = SyncedRowModel(
      kind: change.kind,
      key: change.key,
      data: change.data,
      isAutomatic: change.isAutomatic,
      changedAt: change.changedAt,
      revision: ++_revision,
    );
  }

  static bool _wins(SyncChangeModel change, SyncedRowModel saved) {
    if (change.baseRevision == saved.revision) return true;
    if (change.isAutomatic) return false;
    return saved.isAutomatic || !change.changedAt.isBefore(saved.changedAt);
  }

  static SyncedRowModel _overTheWire(SyncedRowModel row) =>
      SyncedRowModel.fromJson(row.toJson());
}
