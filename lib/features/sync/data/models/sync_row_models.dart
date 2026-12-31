import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';

part 'sync_row_models.freezed.dart';
part 'sync_row_models.g.dart';

/// A row's table and primary key.
typedef SyncKey = (String kind, String key);

/// A row as the server has it. Its [data] is null if it was deleted.
@freezed
abstract class SyncedRowModel with _$SyncedRowModel {
  const factory SyncedRowModel({
    required String kind,
    required String key,
    required Map<String, Object?>? data,
    required bool isAutomatic,
    required DateTime changedAt,
    required int revision,
  }) = _SyncedRowModel;

  factory SyncedRowModel.fromJson(Json json) => _$SyncedRowModelFromJson(json);

  const SyncedRowModel._();

  SyncKey get syncKey => (kind, key);
}

/// A row that was changed on this device, based on [baseRevision].
@freezed
abstract class SyncChangeModel with _$SyncChangeModel {
  const factory SyncChangeModel({
    required String kind,
    required String key,
    required Map<String, Object?>? data,
    required bool isAutomatic,
    required DateTime changedAt,
    required int baseRevision,

    /// Its place in the queue on this device.
    @JsonKey(includeToJson: false, includeFromJson: false)
    @Default(0)
    int changeNumber,
  }) = _SyncChangeModel;

  factory SyncChangeModel.fromJson(Json json) =>
      _$SyncChangeModelFromJson(json);

  const SyncChangeModel._();

  SyncKey get syncKey => (kind, key);
}

@freezed
abstract class ChangesPageModel with _$ChangesPageModel {
  const factory ChangesPageModel({
    required List<SyncedRowModel> rows,
    @Default(false) bool hasMore,

    /// The latest number of the account.
    @Default(0) int revision,
  }) = _ChangesPageModel;

  factory ChangesPageModel.fromJson(Json json) =>
      _$ChangesPageModelFromJson(json);
}
