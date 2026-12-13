// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dummy_json_products_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DummyJsonProductsResponseDto _$DummyJsonProductsResponseDtoFromJson(
  Map<String, dynamic> json,
) => _DummyJsonProductsResponseDto(
  products:
      (json['products'] as List<dynamic>?)
          ?.map((e) => DummyJsonProductDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DummyJsonProductDto>[],
  total: (json['total'] as num?)?.toInt() ?? 0,
  skip: (json['skip'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$DummyJsonProductsResponseDtoToJson(
  _DummyJsonProductsResponseDto instance,
) => <String, dynamic>{
  'products': instance.products,
  'total': instance.total,
  'skip': instance.skip,
};
