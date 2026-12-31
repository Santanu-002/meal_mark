import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/domain/entities/meal_settings.dart';

part 'meal_settings_model.freezed.dart';
part 'meal_settings_model.g.dart';

/// [MealSettings] as they are saved on the device.
@freezed
abstract class MealSettingsModel with _$MealSettingsModel {
  const factory MealSettingsModel({
    required CalendarView view,
    required CalendarColors colors,
    required bool hasChosenMarking,
    // Settings of earlier versions do not have these.
    @Default(false) bool hasChosenPayments,
    @Default(false) bool hasDeclinedNotifications,
  }) = _MealSettingsModel;

  factory MealSettingsModel.fromJson(Json json) =>
      _$MealSettingsModelFromJson(json);

  factory MealSettingsModel.fromEntity(MealSettings settings) =>
      MealSettingsModel(
        view: settings.view,
        colors: settings.colors,
        hasChosenMarking: settings.hasChosenMarking,
        hasChosenPayments: settings.hasChosenPayments,
        hasDeclinedNotifications: settings.hasDeclinedNotifications,
      );

  const MealSettingsModel._();

  MealSettings toEntity() => MealSettings(
    view: view,
    colors: colors,
    hasChosenMarking: hasChosenMarking,
    hasChosenPayments: hasChosenPayments,
    hasDeclinedNotifications: hasDeclinedNotifications,
  );
}
