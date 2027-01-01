import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/domain/entities/marking.dart';

part 'marking_model.freezed.dart';
part 'marking_model.g.dart';

/// A [Marking] as JSON, for the survey's draft.
@freezed
abstract class MarkingModel with _$MarkingModel {
  const factory MarkingModel({
    required bool isAutomatic,
    required int autoDelay,
    required bool notifies,
  }) = _MarkingModel;

  factory MarkingModel.fromJson(Json json) => _$MarkingModelFromJson(json);

  factory MarkingModel.fromEntity(Marking marking) => MarkingModel(
    isAutomatic: marking.isAutomatic,
    autoDelay: marking.autoDelay,
    notifies: marking.notifies,
  );

  const MarkingModel._();

  Marking toEntity() => Marking(
    isAutomatic: isAutomatic,
    autoDelay: autoDelay,
    notifies: notifies,
  );
}
