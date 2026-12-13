import '../../domain/entities/checkout_config.dart';
import '../../domain/entities/store.dart';
import '../models/checkout_config_dto.dart';
import '../models/store_dto.dart';

extension CheckoutConfigDtoMapper on CheckoutConfigDto {
  /// Секунды → Duration. Ноль и меньше заменяем минимумом в секунду,
  /// чтобы опрос не ушёл в бесконечный цикл без пауз.
  CheckoutConfig toEntity() => CheckoutConfig(
    cashOnDeliveryEnabled: cashOnDeliveryEnabled,
    qrPollInterval: _seconds(qrPollIntervalSec),
    qrTimeout: _seconds(qrTimeoutSec),
    qrAutoPayDelay: _seconds(qrAutoPayDelaySec),
  );

  static Duration _seconds(int value) =>
      Duration(seconds: value < 1 ? 1 : value);
}

extension StoreDtoMapper on StoreDto {
  Store toEntity() => Store(
    id: storeId,
    city: city,
    address: address,
    workHours: workHours,
    phone: phone,
  );
}
