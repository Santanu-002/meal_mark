// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_setup_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentSetupModel _$PaymentSetupModelFromJson(Map<String, dynamic> json) =>
    _PaymentSetupModel(
      vendorId: json['vendor_id'] as String,
      countFrom: DateTime.parse(json['count_from'] as String),
      billFrom: DateTime.parse(json['bill_from'] as String),
      charging: $enumDecode(_$ChargingEnumMap, json['charging']),
      pricePaise: (json['price_paise'] as num?)?.toInt(),
      cycle: $enumDecode(_$BillCycleEnumMap, json['cycle']),
      cycleDays: (json['cycle_days'] as num).toInt(),
      paid: $enumDecodeNullable(_$PaidAnswerEnumMap, json['paid']),
      paidPaise: (json['paid_paise'] as num?)?.toInt(),
      paidOn: json['paid_on'] == null
          ? null
          : DateTime.parse(json['paid_on'] as String),
      useFrom: json['use_from'] == null
          ? null
          : DateTime.parse(json['use_from'] as String),
      leftPaise: (json['left_paise'] as num?)?.toInt(),
      owedPaise: (json['owed_paise'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaymentSetupModelToJson(_PaymentSetupModel instance) =>
    <String, dynamic>{
      'vendor_id': instance.vendorId,
      'count_from': instance.countFrom.toIso8601String(),
      'bill_from': instance.billFrom.toIso8601String(),
      'charging': _$ChargingEnumMap[instance.charging]!,
      'price_paise': instance.pricePaise,
      'cycle': _$BillCycleEnumMap[instance.cycle]!,
      'cycle_days': instance.cycleDays,
      'paid': _$PaidAnswerEnumMap[instance.paid],
      'paid_paise': instance.paidPaise,
      'paid_on': instance.paidOn?.toIso8601String(),
      'use_from': instance.useFrom?.toIso8601String(),
      'left_paise': instance.leftPaise,
      'owed_paise': instance.owedPaise,
    };

const _$ChargingEnumMap = {
  Charging.perPlate: 'perPlate',
  Charging.fixed: 'fixed',
};

const _$BillCycleEnumMap = {
  BillCycle.weekly: 'weekly',
  BillCycle.twiceAMonth: 'twiceAMonth',
  BillCycle.monthly: 'monthly',
  BillCycle.everyDays: 'everyDays',
  BillCycle.none: 'none',
};

const _$PaidAnswerEnumMap = {
  PaidAnswer.paid: 'paid',
  PaidAnswer.later: 'later',
  PaidAnswer.after: 'after',
  PaidAnswer.owes: 'owes',
};
