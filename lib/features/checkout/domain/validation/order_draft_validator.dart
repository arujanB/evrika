import '../../../orders/domain/entities/order_draft.dart';
import '../../../orders/domain/entities/order_enums.dart';

/// Что мешает оформить заказ. Текст подбирает UI.
enum OrderDraftError {
  emptyCart,

  /// Доставка, но адрес пустой или слишком короткий.
  addressRequired,

  /// Самовывоз, но магазин не выбран.
  storeRequired,

  /// Оплата при получении выключена в конфиге.
  cashUnavailable,
}

/// Проверка черновика заказа перед отправкой. `null` — можно оформлять.
abstract final class OrderDraftValidator {
  /// Короче — это точно не адрес («д», «ул»).
  static const int minAddressLength = 5;

  static OrderDraftError? validate(
    OrderDraft draft, {
    required bool cashOnDeliveryEnabled,
  }) {
    if (draft.items.isEmpty) return OrderDraftError.emptyCart;
    switch (draft.deliveryType) {
      case DeliveryType.delivery:
        if ((draft.address ?? '').trim().length < minAddressLength) {
          return OrderDraftError.addressRequired;
        }
      case DeliveryType.pickup:
        if (draft.storeId == null) return OrderDraftError.storeRequired;
    }
    if (draft.paymentMethod == PaymentMethod.cash && !cashOnDeliveryEnabled) {
      return OrderDraftError.cashUnavailable;
    }
    return null;
  }
}
