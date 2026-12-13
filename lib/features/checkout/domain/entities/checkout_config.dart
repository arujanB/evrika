import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkout_config.freezed.dart';

/// Настройки оформления и оплаты из `/content?type=config`.
@freezed
abstract class CheckoutConfig with _$CheckoutConfig {
  const factory CheckoutConfig({
    /// Показывать ли «Оплата при получении».
    @Default(false) bool cashOnDeliveryEnabled,

    /// Как часто экран QR спрашивает статус заказа.
    @Default(Duration(seconds: 3)) Duration qrPollInterval,

    /// Сколько действует QR-код.
    @Default(Duration(seconds: 120)) Duration qrTimeout,

    /// Через сколько «банк» сам оплатит QR (имитация).
    @Default(Duration(seconds: 10)) Duration qrAutoPayDelay,
  }) = _CheckoutConfig;
}
