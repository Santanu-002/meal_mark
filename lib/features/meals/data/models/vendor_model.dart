import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:meal_mark/core/network/model/api_response.dart';
import 'package:meal_mark/features/meals/domain/entities/label_color.dart';
import 'package:meal_mark/features/meals/domain/entities/vendor.dart';

part 'vendor_model.freezed.dart';
part 'vendor_model.g.dart';

/// A [Vendor] as JSON.
@freezed
abstract class VendorModel with _$VendorModel {
  const factory VendorModel({
    required String id,
    required String name,
    required LabelColor color,
    required VendorIcon icon,
  }) = _VendorModel;

  factory VendorModel.fromJson(Json json) => _$VendorModelFromJson(json);

  factory VendorModel.fromEntity(Vendor vendor) => VendorModel(
    id: vendor.id,
    name: vendor.name,
    color: vendor.color,
    icon: vendor.icon,
  );

  const VendorModel._();

  Vendor toEntity() => Vendor(id: id, name: name, color: color, icon: icon);
}
