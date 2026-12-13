// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_config_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CheckoutConfigDto _$CheckoutConfigDtoFromJson(Map<String, dynamic> json) =>
    _CheckoutConfigDto(
      cashOnDeliveryEnabled: json['cashOnDeliveryEnabled'] as bool? ?? false,
      qrPollIntervalSec: (json['qrPollIntervalSec'] as num?)?.toInt() ?? 3,
      qrTimeoutSec: (json['qrTimeoutSec'] as num?)?.toInt() ?? 120,
      qrAutoPayDelaySec: (json['qrAutoPayDelaySec'] as num?)?.toInt() ?? 10,
    );

Map<String, dynamic> _$CheckoutConfigDtoToJson(_CheckoutConfigDto instance) =>
    <String, dynamic>{
      'cashOnDeliveryEnabled': instance.cashOnDeliveryEnabled,
      'qrPollIntervalSec': instance.qrPollIntervalSec,
      'qrTimeoutSec': instance.qrTimeoutSec,
      'qrAutoPayDelaySec': instance.qrAutoPayDelaySec,
    };
