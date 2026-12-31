import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_setup.dart';
import 'package:meal_mark/features/payments/domain/entities/payment_terms.dart';

part 'payment_setup_model.freezed.dart';
part 'payment_setup_model.g.dart';

/// A [PaymentSetup] as JSON, for the survey's draft.
@freezed
abstract class PaymentSetupModel with _$PaymentSetupModel {
  const factory PaymentSetupModel({
    required String vendorId,
    required DateTime countFrom,
    required DateTime billFrom,
    required Charging charging,
    int? pricePaise,
    required BillCycle cycle,
    required int cycleDays,
    PaidAnswer? paid,
    int? paidPaise,
    DateTime? paidOn,
    DateTime? useFrom,
    int? leftPaise,
    int? owedPaise,
  }) = _PaymentSetupModel;

  factory PaymentSetupModel.fromJson(Json json) =>
      _$PaymentSetupModelFromJson(json);

  factory PaymentSetupModel.fromEntity(PaymentSetup setup) => PaymentSetupModel(
    vendorId: setup.vendorId,
    countFrom: setup.countFrom,
    billFrom: setup.billFrom,
    charging: setup.charging,
    pricePaise: setup.pricePaise,
    cycle: setup.cycle,
    cycleDays: setup.cycleDays,
    paid: setup.paid,
    paidPaise: setup.paidPaise,
    paidOn: setup.paidOn,
    useFrom: setup.useFrom,
    leftPaise: setup.leftPaise,
    owedPaise: setup.owedPaise,
  );

  const PaymentSetupModel._();

  PaymentSetup toEntity() => PaymentSetup(
    vendorId: vendorId,
    countFrom: countFrom,
    billFrom: billFrom,
    charging: charging,
    pricePaise: pricePaise,
    cycle: cycle,
    cycleDays: cycleDays,
    paid: paid,
    paidPaise: paidPaise,
    paidOn: paidOn,
    useFrom: useFrom,
    leftPaise: leftPaise,
    owedPaise: owedPaise,
  );
}
