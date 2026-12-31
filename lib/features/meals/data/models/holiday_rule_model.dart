import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/domain/entities/holiday_rule.dart';

part 'holiday_rule_model.freezed.dart';
part 'holiday_rule_model.g.dart';

/// A [HolidayRule] as JSON.
@freezed
abstract class HolidayRuleModel with _$HolidayRuleModel {
  const factory HolidayRuleModel({
    required String id,
    required HolidayDatesModel dates,
    String? mealId,
    String? vendorId,
    int? minute,
  }) = _HolidayRuleModel;

  factory HolidayRuleModel.fromJson(Json json) =>
      _$HolidayRuleModelFromJson(json);

  factory HolidayRuleModel.fromEntity(HolidayRule rule) => HolidayRuleModel(
    id: rule.id,
    dates: HolidayDatesModel.fromEntity(rule.dates),
    mealId: rule.mealId,
    vendorId: rule.vendorId,
    minute: rule.minute,
  );

  const HolidayRuleModel._();

  HolidayRule toEntity() => HolidayRule(
    id: id,
    dates: dates.toEntity(),
    mealId: mealId,
    vendorId: vendorId,
    minute: minute,
  );
}

@freezed
sealed class HolidayDatesModel with _$HolidayDatesModel {
  const factory HolidayDatesModel.range({
    required DateTime from,
    DateTime? to,
  }) = _Range;

  const factory HolidayDatesModel.monthly({
    required int weekday,
    required Set<int> weeks,
  }) = _Monthly;

  const factory HolidayDatesModel.alternate({required DateTime from}) =
      _Alternate;

  factory HolidayDatesModel.fromJson(Json json) =>
      _$HolidayDatesModelFromJson(json);

  factory HolidayDatesModel.fromEntity(HolidayDates dates) => switch (dates) {
    HolidayRange(:final from, :final to) => HolidayDatesModel.range(
      from: from,
      to: to,
    ),
    MonthlyHoliday(:final weekday, :final weeks) => HolidayDatesModel.monthly(
      weekday: weekday,
      weeks: weeks,
    ),
    AlternateHoliday(:final from) => HolidayDatesModel.alternate(from: from),
  };

  const HolidayDatesModel._();

  HolidayDates toEntity() => switch (this) {
    _Range(:final from, :final to) => HolidayDates.range(from: from, to: to),
    _Monthly(:final weekday, :final weeks) => HolidayDates.monthly(
      weekday: weekday,
      weeks: weeks,
    ),
    _Alternate(:final from) => HolidayDates.alternate(from: from),
  };
}
