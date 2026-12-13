// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryDataDto _$CategoryDataDtoFromJson(Map<String, dynamic> json) =>
    _CategoryDataDto(
      id: json['id'] as String,
      source: json['source'] as String,
      slug: json['slug'] as String?,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CategoryDataDtoToJson(_CategoryDataDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'source': instance.source,
      'slug': instance.slug,
      'order': instance.order,
    };
