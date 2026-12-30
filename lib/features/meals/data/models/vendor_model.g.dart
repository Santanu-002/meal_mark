// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorModel _$VendorModelFromJson(Map<String, dynamic> json) => _VendorModel(
  id: json['id'] as String,
  name: json['name'] as String,
  color: $enumDecode(_$VendorColorEnumMap, json['color']),
  icon: $enumDecode(_$VendorIconEnumMap, json['icon']),
);

Map<String, dynamic> _$VendorModelToJson(_VendorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': _$VendorColorEnumMap[instance.color]!,
      'icon': _$VendorIconEnumMap[instance.icon]!,
    };

const _$VendorColorEnumMap = {
  VendorColor.orange: 'orange',
  VendorColor.green: 'green',
  VendorColor.blue: 'blue',
  VendorColor.purple: 'purple',
  VendorColor.pink: 'pink',
  VendorColor.teal: 'teal',
  VendorColor.amber: 'amber',
  VendorColor.brown: 'brown',
};

const _$VendorIconEnumMap = {
  VendorIcon.tiffin: 'tiffin',
  VendorIcon.restaurant: 'restaurant',
  VendorIcon.home: 'home',
  VendorIcon.canteen: 'canteen',
  VendorIcon.cafe: 'cafe',
  VendorIcon.delivery: 'delivery',
};
