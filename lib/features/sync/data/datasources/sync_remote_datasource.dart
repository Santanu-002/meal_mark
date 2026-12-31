import 'package:dio/dio.dart';

import 'package:meal_mark/core/common/mixins/base_remote_datasource.dart';
import 'package:meal_mark/core/network/api/api_endpoints.dart';
import 'package:meal_mark/features/sync/data/models/sync_row_models.dart';

class SyncRemoteDataSource with BaseRemoteDataSource {
  const SyncRemoteDataSource(this._dio, {required this.formatVersion});

  final Dio _dio;

  /// The version of the tables. The server turns down phones that are behind.
  final int formatVersion;

  static final _options = Options(receiveTimeout: ApiEndpoints.wakeUpTimeout);

  /// Starts a copy on the server, unless there is one.
  Future<void> start({required Future<void> cancelled}) => performApiCall(
    request: () => _dio.put(
      ApiEndpoints.sync,
      data: {'format_version': formatVersion},
      options: _options,
      cancelToken: cancelTokenFrom(cancelled),
    ),
    fromData: (_) {},
  );

  /// The next rows that changed after [revision], oldest first.
  Future<ChangesPageModel> pull(
    int revision, {
    required Future<void> cancelled,
  }) => performApiCall(
    request: () => _dio.get(
      ApiEndpoints.syncChanges,
      queryParameters: {'after': revision, 'format_version': formatVersion},
      options: _options,
      cancelToken: cancelTokenFrom(cancelled),
    ),
    fromData: ChangesPageModel.fromJson,
  );

  /// Sends [changes], and returns what the server has now for each.
  Future<List<SyncedRowModel>> push(
    List<SyncChangeModel> changes, {
    required Future<void> cancelled,
  }) => performApiCall(
    request: () => _dio.post(
      ApiEndpoints.syncChanges,
      data: {
        'format_version': formatVersion,
        'sent_at': DateTime.now().toUtc().toIso8601String(),
        'changes': [for (final change in changes) change.toJson()],
      },
      options: _options,
      cancelToken: cancelTokenFrom(cancelled),
    ),
    fromData: (data) => ChangesPageModel.fromJson(data).rows,
  );
}
