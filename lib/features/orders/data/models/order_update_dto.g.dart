// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_update_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderUpdateDto _$OrderUpdateDtoFromJson(Map<String, dynamic> json) =>
    _OrderUpdateDto(
      paymentStatus: json['paymentStatus'] as String?,
      status: json['status'] as String?,
      shipments: (json['shipments'] as List<dynamic>?)
          ?.map((e) => ShipmentDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderUpdateDtoToJson(_OrderUpdateDto instance) =>
    <String, dynamic>{
      'paymentStatus': ?instance.paymentStatus,
      'status': ?instance.status,
      'shipments': ?instance.shipments?.map((e) => e.toJson()).toList(),
    };
