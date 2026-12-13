// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItemDto _$CartItemDtoFromJson(Map<String, dynamic> json) => _CartItemDto(
  productId: (json['productId'] as num).toInt(),
  title: json['title'] as String,
  price: (json['price'] as num).toInt(),
  oldPrice: (json['oldPrice'] as num?)?.toInt(),
  stock: (json['stock'] as num).toInt(),
  imageUrl: json['imageUrl'] as String?,
  dcId: json['dcId'] as String,
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$CartItemDtoToJson(_CartItemDto instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'title': instance.title,
      'price': instance.price,
      'oldPrice': instance.oldPrice,
      'stock': instance.stock,
      'imageUrl': instance.imageUrl,
      'dcId': instance.dcId,
      'quantity': instance.quantity,
    };
