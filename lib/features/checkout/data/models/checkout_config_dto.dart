import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_config_dto.freezed.dart';
part 'checkout_config_dto.g.dart';

/// Поле `data` записи `/content?type=config`. Значения по умолчанию —
/// на случай, если в записи нет какого-то поля.
@freezed
abstract class CheckoutConfigDto with _$CheckoutConfigDto {
  const factory CheckoutConfigDto({
    @Default(false) bool cashOnDeliveryEnabled,
    @Default(3) int qrPollIntervalSec,
    @Default(120) int qrTimeoutSec,
    @Default(10) int qrAutoPayDelaySec,
  }) = _CheckoutConfigDto;

  factory CheckoutConfigDto.fromJson(Map<String, dynamic> json) =>
      _$CheckoutConfigDtoFromJson(json);
}
