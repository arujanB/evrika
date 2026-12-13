// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BannerDataDto _$BannerDataDtoFromJson(Map<String, dynamic> json) =>
    _BannerDataDto(
      id: json['id'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      link: json['link'] as String?,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BannerDataDtoToJson(_BannerDataDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'imageUrl': instance.imageUrl,
      'link': instance.link,
      'order': instance.order,
    };
