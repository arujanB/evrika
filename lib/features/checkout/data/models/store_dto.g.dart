// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoreDto _$StoreDtoFromJson(Map<String, dynamic> json) => _StoreDto(
  storeId: (json['storeId'] as num).toInt(),
  city: json['city'] as String? ?? '',
  address: json['address'] as String? ?? '',
  workHours: json['workHours'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
);

Map<String, dynamic> _$StoreDtoToJson(_StoreDto instance) => <String, dynamic>{
  'storeId': instance.storeId,
  'city': instance.city,
  'address': instance.address,
  'workHours': instance.workHours,
  'phone': instance.phone,
};
