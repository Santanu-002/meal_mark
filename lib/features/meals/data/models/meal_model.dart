import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/meal.dart';

part 'meal_model.freezed.dart';
part 'meal_model.g.dart';

/// A [Meal] as JSON.
@freezed
abstract class MealModel with _$MealModel {
  const factory MealModel({
    required String id,
    required String name,
    required MealIcon icon,
    required DateTime startsOn,
    required int halfPlates,
    required bool isBlankNotTaken,
    required List<MealDayModel> days,
    LabelColor? color,
  }) = _MealModel;

  factory MealModel.fromJson(Json json) => _$MealModelFromJson(json);

  factory MealModel.fromEntity(Meal meal) => MealModel(
    id: meal.id,
    name: meal.name,
    icon: meal.icon,
    color: meal.color,
    startsOn: meal.startsOn,
    halfPlates: meal.halfPlates,
    isBlankNotTaken: meal.isBlankNotTaken,
    days: [
      for (final day in meal.days)
        MealDayModel(
          vendorId: day.vendorId,
          minute: day.minute,
          isOff: day.isOff,
        ),
    ],
  );

  const MealModel._();

  Meal toEntity() => Meal(
    id: id,
    name: name,
    icon: icon,
    color: color,
    startsOn: startsOn,
    halfPlates: halfPlates,
    isBlankNotTaken: isBlankNotTaken,
    days: [
      for (final day in days)
        MealDay(vendorId: day.vendorId, minute: day.minute, isOff: day.isOff),
    ],
  );
}

@freezed
abstract class MealDayModel with _$MealDayModel {
  const factory MealDayModel({
    required bool isOff,
    String? vendorId,
    int? minute,
  }) = _MealDayModel;

  factory MealDayModel.fromJson(Json json) => _$MealDayModelFromJson(json);
}
