import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../orders/domain/entities/order.dart';
import '../../domain/entities/checkout_config.dart';

part 'qr_payment_state.freezed.dart';

enum QrPaymentStage {
  loading,

  /// Не удалось загрузить заказ или конфиг.
  error,

  /// QR на экране, идут таймеры и опрос.
  waiting,
  paid,

  /// Время вышло: QR скрыт, есть «Повторить».
  expired,
}

@freezed
abstract class QrPaymentState with _$QrPaymentState {
  const factory QrPaymentState({
    @Default(QrPaymentStage.loading) QrPaymentStage stage,
    Order? order,
    CheckoutConfig? config,

    /// Сколько ещё действует QR.
    @Default(Duration.zero) Duration remaining,

    /// Ошибка загрузки ([QrPaymentStage.error]) или «Повторить» (SnackBar).
    Failure? failure,

    /// Идёт «Повторить»: кнопка неактивна.
    @Default(false) bool isRestarting,
  }) = _QrPaymentState;
}
