import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../domain/entities/checkout_options.dart';
import '../../domain/validation/order_draft_validator.dart';

part 'checkout_state.freezed.dart';

/// Состояние оформления. Текст адреса хранит контроллер на экране.
@freezed
abstract class CheckoutState with _$CheckoutState {
  const factory CheckoutState({
    /// Конфиг и магазины. `null` — ещё не загрузили.
    CheckoutOptions? options,
    @Default(false) bool isLoading,

    /// Не удалось загрузить [options] (например, нет сети).
    Failure? loadFailure,
    @Default(DeliveryType.pickup) DeliveryType deliveryType,
    int? storeId,
    @Default(PaymentMethod.card) PaymentMethod paymentMethod,

    /// Что не так с формой; показываем после нажатия «Подтвердить».
    OrderDraftError? draftError,

    /// Заказ создаётся: кнопка неактивна, повторный вызов игнорируется.
    @Default(false) bool isSubmitting,

    /// Ошибка создания заказа — для SnackBar.
    Failure? submitFailure,

    /// Заказ создан: экран переходит к оплате или к «Заказ оформлен».
    Order? placedOrder,
  }) = _CheckoutState;

  const CheckoutState._();

  bool get cashOnDeliveryEnabled =>
      options?.config.cashOnDeliveryEnabled ?? false;
}
