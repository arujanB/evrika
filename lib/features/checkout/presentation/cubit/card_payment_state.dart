import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../orders/domain/entities/order.dart';
import '../../domain/validation/card_validator.dart';

part 'card_payment_state.freezed.dart';

/// Состояние оплаты картой. Сами поля хранят контроллеры на экране:
/// данные карты не попадают ни в состояние, ни в логи.
@freezed
abstract class CardPaymentState with _$CardPaymentState {
  const factory CardPaymentState({
    /// Заказ (для суммы на кнопке). `null` — ещё загружаем.
    Order? order,
    Failure? loadFailure,
    CardFieldError? numberError,
    CardFieldError? expiryError,
    CardFieldError? cvvError,

    /// Идёт оплата: кнопка неактивна, повторное нажатие игнорируется.
    @Default(false) bool isPaying,

    /// Банк отказал — можно попробовать другую карту.
    @Default(false) bool declined,

    /// Сеть или сервер подвели при оплате.
    Failure? payFailure,

    /// Оплачено: экран очищает корзину и уходит на «Заказ оформлен».
    @Default(false) bool paid,
  }) = _CardPaymentState;
}
