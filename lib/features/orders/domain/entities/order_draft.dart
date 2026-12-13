import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/entities/cart_item.dart';
import 'order_enums.dart';

part 'order_draft.freezed.dart';

/// Всё, что нужно для создания заказа. Статусы, отправления и сумму
/// «сервер» (слой data, см. README) посчитает сам.
@freezed
abstract class OrderDraft with _$OrderDraft {
  const factory OrderDraft({
    required int userId,
    required DeliveryType deliveryType,
    int? storeId,

    /// «Город, адрес» выбранного магазина: снимок для экрана заказа.
    String? storeAddress,
    String? address,
    required PaymentMethod paymentMethod,
    required List<CartItem> items,
  }) = _OrderDraft;
}
