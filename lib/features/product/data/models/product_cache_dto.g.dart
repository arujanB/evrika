// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_cache_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductCacheDto _$ProductCacheDtoFromJson(Map<String, dynamic> json) =>
    _ProductCacheDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      brand: json['brand'] as String?,
      price: (json['price'] as num).toInt(),
      oldPrice: (json['oldPrice'] as num?)?.toInt(),
      stock: (json['stock'] as num).toInt(),
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      thumbnailUrl: json['thumbnailUrl'] as String?,
      dcId: json['dcId'] as String,
      specs:
          (json['specs'] as List<dynamic>?)
              ?.map((e) => ProductSpecDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ProductSpecDto>[],
    );

Map<String, dynamic> _$ProductCacheDtoToJson(_ProductCacheDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'brand': instance.brand,
      'price': instance.price,
      'oldPrice': instance.oldPrice,
      'stock': instance.stock,
      'images': instance.images,
      'thumbnailUrl': instance.thumbnailUrl,
      'dcId': instance.dcId,
      'specs': instance.specs,
    };
