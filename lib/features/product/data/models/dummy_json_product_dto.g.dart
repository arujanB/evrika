// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dummy_json_product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DummyJsonProductDto _$DummyJsonProductDtoFromJson(Map<String, dynamic> json) =>
    _DummyJsonProductDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      brand: json['brand'] as String?,
      sku: json['sku'] as String?,
      weight: json['weight'] as num?,
      dimensions: json['dimensions'] == null
          ? null
          : DummyJsonDimensionsDto.fromJson(
              json['dimensions'] as Map<String, dynamic>,
            ),
      warrantyInformation: json['warrantyInformation'] as String?,
      thumbnail: json['thumbnail'] as String?,
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$DummyJsonProductDtoToJson(
  _DummyJsonProductDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
  'price': instance.price,
  'discountPercentage': instance.discountPercentage,
  'stock': instance.stock,
  'brand': instance.brand,
  'sku': instance.sku,
  'weight': instance.weight,
  'dimensions': instance.dimensions,
  'warrantyInformation': instance.warrantyInformation,
  'thumbnail': instance.thumbnail,
  'images': instance.images,
};

_DummyJsonDimensionsDto _$DummyJsonDimensionsDtoFromJson(
  Map<String, dynamic> json,
) => _DummyJsonDimensionsDto(
  width: (json['width'] as num?)?.toDouble() ?? 0,
  height: (json['height'] as num?)?.toDouble() ?? 0,
  depth: (json['depth'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$DummyJsonDimensionsDtoToJson(
  _DummyJsonDimensionsDto instance,
) => <String, dynamic>{
  'width': instance.width,
  'height': instance.height,
  'depth': instance.depth,
};
