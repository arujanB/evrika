import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_enums.dart';

part 'order.freezed.dart';

/// Товар в отправлении: снимок на момент заказа.
@freezed
abstract class OrderItem with _$OrderItem {
  const factory OrderItem({
    required int productId,
    required String title,
    required int price,
    required int quantity,
    String? imageUrl,
  }) = _OrderItem;
}

/// Запись истории отправления: когда сменился статус.
@freezed
abstract class ShipmentHistoryEntry with _$ShipmentHistoryEntry {
  const factory ShipmentHistoryEntry({
    required ShipmentStatus status,
    required DateTime at,
  }) = _ShipmentHistoryEntry;
}

/// Отправление: товары с одного распределительного центра ([dcId]).
@freezed
abstract class Shipment with _$Shipment {
  const factory Shipment({
    /// Порядковый номер внутри заказа: «1», «2». На экране — «12-1».
    required String id,
    required String dcId,
    required ShipmentStatus status,
    required List<OrderItem> items,
    @Default(<ShipmentHistoryEntry>[]) List<ShipmentHistoryEntry> history,
  }) = _Shipment;
}

/// Заказ. Суммы — целые тенге.
@freezed
abstract class Order with _$Order {
  const factory Order({
    required String id,
    required int userId,
    required DateTime createdAt,
    required OrderStatus status,
    required PaymentMethod paymentMethod,
    required PaymentStatus paymentStatus,
    required DeliveryType deliveryType,

    /// Магазин самовывоза. Только при [DeliveryType.pickup].
    int? storeId,

    /// Адрес доставки. Только при [DeliveryType.delivery].
    String? address,
    required int total,
    @Default(<Shipment>[]) List<Shipment> shipments,
  }) = _Order;
}
