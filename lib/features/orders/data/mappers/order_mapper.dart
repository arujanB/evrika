import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';
import '../models/order_dto.dart';
import '../models/order_update_dto.dart';

/// Строки JSON ↔ enum. `switch` исчерпывающий: добавим значение в enum —
/// компилятор потребует указать его строку. Незнакомая строка от сервера
/// не роняет приложение: берём безопасное значение по умолчанию.
abstract final class OrderCodes {
  static String orderStatus(OrderStatus value) => switch (value) {
    OrderStatus.awaitingPayment => 'awaiting_payment',
    OrderStatus.processing => 'processing',
    OrderStatus.completed => 'completed',
    OrderStatus.cancelled => 'cancelled',
  };

  static String paymentMethod(PaymentMethod value) => switch (value) {
    PaymentMethod.card => 'card',
    PaymentMethod.qr => 'qr',
    PaymentMethod.cash => 'cash',
  };

  static String paymentStatus(PaymentStatus value) => switch (value) {
    PaymentStatus.pending => 'pending',
    PaymentStatus.paid => 'paid',
    PaymentStatus.failed => 'failed',
    PaymentStatus.expired => 'expired',
  };

  static String deliveryType(DeliveryType value) => switch (value) {
    DeliveryType.delivery => 'delivery',
    DeliveryType.pickup => 'pickup',
  };

  static String shipmentStatus(ShipmentStatus value) => switch (value) {
    ShipmentStatus.created => 'created',
    ShipmentStatus.assembling => 'assembling',
    ShipmentStatus.inTransit => 'in_transit',
    ShipmentStatus.readyForPickup => 'ready_for_pickup',
    ShipmentStatus.delivered => 'delivered',
    ShipmentStatus.cancelled => 'cancelled',
  };

  /// Обратный поиск: строка → значение из [values], или [fallback].
  static T parse<T>(
    List<T> values,
    String Function(T value) code,
    String raw,
    T fallback,
  ) {
    for (final T value in values) {
      if (code(value) == raw) return value;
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
      OrderStatus.values,
      OrderCodes.orderStatus,
      status,
      OrderStatus.processing,
    ),
    paymentMethod: OrderCodes.parse(
      PaymentMethod.values,
      OrderCodes.paymentMethod,
      paymentMethod,
      PaymentMethod.card,
    ),
    paymentStatus: OrderCodes.parse(
      PaymentStatus.values,
      OrderCodes.paymentStatus,
      paymentStatus,
      PaymentStatus.pending,
    ),
    deliveryType: OrderCodes.parse(
      DeliveryType.values,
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
    ShipmentStatus.values,
    OrderCodes.shipmentStatus,
    value,
    ShipmentStatus.created,
  );
}

/// Тело PUT для смены статуса оплаты. Оплачен — заказ уходит
/// в обработку; иначе он всё ещё ждёт оплаты. Общее для репозитория
/// заказов и имитации банка, чтобы правило было в одном месте.
OrderUpdateDto paymentStatusUpdate(PaymentStatus status) => OrderUpdateDto(
  paymentStatus: OrderCodes.paymentStatus(status),
  status: OrderCodes.orderStatus(
    status == PaymentStatus.paid
        ? OrderStatus.processing
        : OrderStatus.awaitingPayment,
  ),
);
