// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_record_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentRecordDto _$ContentRecordDtoFromJson(Map<String, dynamic> json) =>
    _ContentRecordDto(
      id: json['id'] as String? ?? '',
      type: json['type'] as String,
      key: json['key'] as String? ?? '',
      data: json['data'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    );

Map<String, dynamic> _$ContentRecordDtoToJson(_ContentRecordDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'key': instance.key,
      'data': instance.data,
    };
