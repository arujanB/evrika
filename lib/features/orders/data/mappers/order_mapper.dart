import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';
import '../models/order_dto.dart';
import '../models/order_update_dto.dart';

/// Строки JSON ↔ enum. Незнакомое значение (сервер добавил новый статус)
/// не роняет приложение: берём безопасное значение по умолчанию.
abstract final class OrderCodes {
  static const Map<OrderStatus, String> orderStatus = {
    OrderStatus.awaitingPayment: 'awaiting_payment',
    OrderStatus.processing: 'processing',
    OrderStatus.completed: 'completed',
    OrderStatus.cancelled: 'cancelled',
  };

  static const Map<PaymentMethod, String> paymentMethod = {
    PaymentMethod.card: 'card',
    PaymentMethod.qr: 'qr',
    PaymentMethod.cash: 'cash',
  };

  static const Map<PaymentStatus, String> paymentStatus = {
    PaymentStatus.pending: 'pending',
    PaymentStatus.paid: 'paid',
    PaymentStatus.failed: 'failed',
    PaymentStatus.expired: 'expired',
  };

  static const Map<DeliveryType, String> deliveryType = {
    DeliveryType.delivery: 'delivery',
    DeliveryType.pickup: 'pickup',
  };

  static const Map<ShipmentStatus, String> shipmentStatus = {
    ShipmentStatus.created: 'created',
    ShipmentStatus.assembling: 'assembling',
    ShipmentStatus.inTransit: 'in_transit',
    ShipmentStatus.readyForPickup: 'ready_for_pickup',
    ShipmentStatus.delivered: 'delivered',
    ShipmentStatus.cancelled: 'cancelled',
  };

  /// Обратный поиск: строка → enum, или [fallback].
  static T parse<T>(Map<T, String> codes, String value, T fallback) {
    for (final MapEntry<T, String> e in codes.entries) {
      if (e.value == value) return e.key;
    }
    return fallback;
  }
}

extension OrderDtoMapper on OrderDto {
  /// [id] у ответа mockapi есть всегда; пустая строка — на всякий случай.
  Order toEntity() => Order(
    id: id ?? '',
    userId: userId,
    createdAt: createdAt.toLocal(),
    status: OrderCodes.parse(
      OrderCodes.orderStatus,
      status,
      OrderStatus.processing,
    ),
    paymentMethod: OrderCodes.parse(
      OrderCodes.paymentMethod,
      paymentMethod,
      PaymentMethod.card,
    ),
    paymentStatus: OrderCodes.parse(
      OrderCodes.paymentStatus,
      paymentStatus,
      PaymentStatus.pending,
    ),
    deliveryType: OrderCodes.parse(
      OrderCodes.deliveryType,
      deliveryType,
      DeliveryType.pickup,
    ),
    storeId: storeId,
    address: address,
    total: total,
    shipments: [for (final ShipmentDto s in shipments) s.toEntity()],
  );
}

extension ShipmentDtoMapper on ShipmentDto {
  Shipment toEntity() => Shipment(
    id: id,
    dcId: dcId,
    status: _shipmentStatus(status),
    items: [
      for (final OrderItemDto i in items)
        OrderItem(
          productId: i.productId,
          title: i.title,
          price: i.price,
          quantity: i.qty,
          imageUrl: i.imageUrl,
        ),
    ],
    history: [
      for (final ShipmentHistoryDto h in history)
        ShipmentHistoryEntry(
          status: _shipmentStatus(h.status),
          at: h.at.toLocal(),
        ),
    ],
  );

  static ShipmentStatus _shipmentStatus(String value) => OrderCodes.parse(
    OrderCodes.shipmentStatus,
    value,
    ShipmentStatus.created,
  );
}

/// Тело PUT для смены статуса оплаты. Оплачен — заказ уходит
/// в обработку; иначе он всё ещё ждёт оплаты. Общее для репозитория
/// заказов и имитации банка, чтобы правило было в одном месте.
OrderUpdateDto paymentStatusUpdate(PaymentStatus status) => OrderUpdateDto(
  paymentStatus: OrderCodes.paymentStatus[status],
  status:
      OrderCodes.orderStatus[status == PaymentStatus.paid
          ? OrderStatus.processing
          : OrderStatus.awaitingPayment],
);
