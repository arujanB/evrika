// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderDto _$OrderDtoFromJson(Map<String, dynamic> json) => _OrderDto(
  id: json['id'] as String?,
  userId: (json['userId'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  status: json['status'] as String,
  paymentMethod: json['paymentMethod'] as String,
  paymentStatus: json['paymentStatus'] as String,
  deliveryType: json['deliveryType'] as String,
  storeId: (json['storeId'] as num?)?.toInt(),
  storeAddress: json['storeAddress'] as String?,
  address: json['address'] as String?,
  total: (json['total'] as num).toInt(),
  shipments:
      (json['shipments'] as List<dynamic>?)
          ?.map((e) => ShipmentDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShipmentDto>[],
);

Map<String, dynamic> _$OrderDtoToJson(_OrderDto instance) => <String, dynamic>{
  'id': ?instance.id,
  'userId': instance.userId,
  'createdAt': instance.createdAt.toIso8601String(),
  'status': instance.status,
  'paymentMethod': instance.paymentMethod,
  'paymentStatus': instance.paymentStatus,
  'deliveryType': instance.deliveryType,
  'storeId': ?instance.storeId,
  'storeAddress': ?instance.storeAddress,
  'address': ?instance.address,
  'total': instance.total,
  'shipments': instance.shipments.map((e) => e.toJson()).toList(),
};

_ShipmentDto _$ShipmentDtoFromJson(Map<String, dynamic> json) => _ShipmentDto(
  id: json['id'] as String,
  dcId: json['dcId'] as String,
  status: json['status'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderItemDto>[],
  history:
      (json['history'] as List<dynamic>?)
          ?.map((e) => ShipmentHistoryDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ShipmentHistoryDto>[],
);

Map<String, dynamic> _$ShipmentDtoToJson(_ShipmentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dcId': instance.dcId,
      'status': instance.status,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'history': instance.history.map((e) => e.toJson()).toList(),
    };

_OrderItemDto _$OrderItemDtoFromJson(Map<String, dynamic> json) =>
    _OrderItemDto(
      productId: (json['productId'] as num).toInt(),
      title: json['title'] as String? ?? '',
      price: (json['price'] as num).toInt(),
      qty: (json['qty'] as num).toInt(),
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$OrderItemDtoToJson(_OrderItemDto instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'title': instance.title,
      'price': instance.price,
      'qty': instance.qty,
      'imageUrl': instance.imageUrl,
    };

_ShipmentHistoryDto _$ShipmentHistoryDtoFromJson(Map<String, dynamic> json) =>
    _ShipmentHistoryDto(
      status: json['status'] as String,
      at: DateTime.parse(json['at'] as String),
      data: json['data'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    );

Map<String, dynamic> _$ShipmentHistoryDtoToJson(_ShipmentHistoryDto instance) =>
    <String, dynamic>{
      'status': instance.status,
      'at': instance.at.toIso8601String(),
      'data': instance.data,
    };
