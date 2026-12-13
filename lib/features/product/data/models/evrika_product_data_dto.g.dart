// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evrika_product_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvrikaProductDataDto _$EvrikaProductDataDtoFromJson(
  Map<String, dynamic> json,
) => _EvrikaProductDataDto(
  productId: (json['productId'] as num).toInt(),
  brand: json['brand'] as String?,
  title: json['title'] as String? ?? '',
  description: json['description'] as String? ?? '',
  price: json['price'] as num,
  oldPrice: json['oldPrice'] as num?,
  stock: (json['stock'] as num?)?.toInt() ?? 0,
  dcId: json['dcId'] as String? ?? '',
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  specs:
      (json['specs'] as List<dynamic>?)
          ?.map((e) => ProductSpecDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductSpecDto>[],
);

Map<String, dynamic> _$EvrikaProductDataDtoToJson(
  _EvrikaProductDataDto instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'brand': instance.brand,
  'title': instance.title,
  'description': instance.description,
  'price': instance.price,
  'oldPrice': instance.oldPrice,
  'stock': instance.stock,
  'dcId': instance.dcId,
  'images': instance.images,
  'specs': instance.specs,
};
