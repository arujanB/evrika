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
      createdAt: json['createdAt'] as String?,
      data: json['data'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    );

Map<String, dynamic> _$ContentRecordDtoToJson(_ContentRecordDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'key': instance.key,
      'createdAt': instance.createdAt,
      'data': instance.data,
    };

_ContentRecordRequestDto _$ContentRecordRequestDtoFromJson(
  Map<String, dynamic> json,
) => _ContentRecordRequestDto(
  type: json['type'] as String,
  key: json['key'] as String,
  createdAt: json['createdAt'] as String,
  data: json['data'] as Map<String, dynamic>,
);

Map<String, dynamic> _$ContentRecordRequestDtoToJson(
  _ContentRecordRequestDto instance,
) => <String, dynamic>{
  'type': instance.type,
  'key': instance.key,
  'createdAt': instance.createdAt,
  'data': instance.data,
};

_ContentDataUpdateDto _$ContentDataUpdateDtoFromJson(
  Map<String, dynamic> json,
) => _ContentDataUpdateDto(data: json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$ContentDataUpdateDtoToJson(
  _ContentDataUpdateDto instance,
) => <String, dynamic>{'data': instance.data};
