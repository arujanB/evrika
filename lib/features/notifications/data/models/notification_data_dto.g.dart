// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationDataDto _$NotificationDataDtoFromJson(Map<String, dynamic> json) =>
    _NotificationDataDto(
      kind: json['kind'] as String? ?? '',
      link: json['link'] as String?,
      orderId: _stringOrNull(json['orderId']),
      shipmentId: _stringOrNull(json['shipmentId']),
      status: json['status'] as String?,
      isRead: json['isRead'] as bool? ?? false,
    );

Map<String, dynamic> _$NotificationDataDtoToJson(
  _NotificationDataDto instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'link': instance.link,
  'orderId': instance.orderId,
  'shipmentId': instance.shipmentId,
  'status': instance.status,
  'isRead': instance.isRead,
};
