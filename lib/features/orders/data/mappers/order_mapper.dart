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
    ShipmentStatus.accepted => 'accepted',
    ShipmentStatus.processed => 'processed',
    ShipmentStatus.assembled => 'assembled',
    ShipmentStatus.handedToCourier => 'handed_to_courier',
    ShipmentStatus.atSortingCenter => 'at_sorting_center',
    ShipmentStatus.outForDelivery => 'out_for_delivery',
    ShipmentStatus.awaitingCustomer => 'awaiting_customer',
    ShipmentStatus.delivered => 'delivered',
  };

  /// Строка статуса отправления → enum. Незнакомая (в том числе старые
  /// `created`, `in_transit`) → [ShipmentStatus.accepted].
  static ShipmentStatus parseShipmentStatus(String raw) => parse(
    ShipmentStatus.values,
    shipmentStatus,
    raw,
    ShipmentStatus.accepted,
  );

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
  Order toEntity() {
    final String orderId = id ?? '';
    final DateTime created = createdAt.toLocal();
    return Order(
      id: orderId,
      userId: userId,
      createdAt: created,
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
      storeAddress: storeAddress,
      address: address,
      total: total,
      shipments: [
        for (final ShipmentDto s in shipments)
          s.toEntity(orderNumber: orderId, orderedAt: created),
      ],
    );
  }
}

extension ShipmentDtoMapper on ShipmentDto {
  /// [orderNumber] и [orderedAt] нужны записи «Принят»: номер заказа
  /// назначает mockapi уже после `POST`, поэтому в `data` его нет.
  Shipment toEntity({
    required String orderNumber,
    required DateTime orderedAt,
  }) => Shipment(
    id: id,
    dcId: dcId,
    status: OrderCodes.parseShipmentStatus(status),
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
          at: h.at.toLocal(),
          details: ShipmentDetailsCodec.fromData(
            OrderCodes.parseShipmentStatus(h.status),
            h.data,
            at: h.at.toLocal(),
            orderNumber: orderNumber,
            orderedAt: orderedAt,
          ),
        ),
    ],
  );
}

/// Данные статуса ↔ `history[].data` (README, «Статусы отправления»).
///
/// Сервер — мок, поэтому читаем осторожно: нет поля или оно не того
/// типа — берём безопасное значение (пустую строку или время записи).
abstract final class ShipmentDetailsCodec {
  static const String orderedAtKey = 'orderedAt';
  static const String courierServiceKey = 'courierService';
  static const String centerNameKey = 'centerName';
  static const String cityKey = 'city';
  static const String expectedDateKey = 'expectedDate';
  static const String pickupCodeKey = 'pickupCode';
  static const String pickupAddressKey = 'pickupAddress';
  static const String windowFromKey = 'windowFrom';
  static const String windowToKey = 'windowTo';
  static const String deliveredAtKey = 'deliveredAt';

  /// Запись в JSON. Номер заказа не пишем: он и так в `id` заказа.
  static Map<String, dynamic> toData(ShipmentStatusDetails details) =>
      switch (details) {
        AcceptedDetails(:final orderedAt) => {orderedAtKey: _iso(orderedAt)},
        ProcessedDetails() => {},
        AssembledDetails() => {},
        HandedToCourierDetails(:final courierService) => {
          courierServiceKey: courierService,
        },
        AtSortingCenterDetails(:final centerName, :final city) => {
          centerNameKey: centerName,
          cityKey: city,
        },
        OutForDeliveryDetails(:final expectedDate) => {
          expectedDateKey: _iso(expectedDate),
        },
        AwaitingCustomerDetails(
          :final pickupCode,
          :final pickupAddress,
          :final windowFrom,
          :final windowTo,
        ) =>
          {
            pickupCodeKey: pickupCode,
            pickupAddressKey: ?pickupAddress,
            windowFromKey: ?_isoOrNull(windowFrom),
            windowToKey: ?_isoOrNull(windowTo),
          },
        DeliveredDetails(:final deliveredAt) => {
          deliveredAtKey: _iso(deliveredAt),
        },
      };

  /// [at] — время записи: им заменяем отсутствующие даты.
  static ShipmentStatusDetails fromData(
    ShipmentStatus status,
    Map<String, dynamic> data, {
    required DateTime at,
    required String orderNumber,
    required DateTime orderedAt,
  }) => switch (status) {
    ShipmentStatus.accepted => ShipmentStatusDetails.accepted(
      orderNumber: orderNumber,
      orderedAt: _date(data, orderedAtKey) ?? orderedAt,
    ),
    ShipmentStatus.processed => const ShipmentStatusDetails.processed(),
    ShipmentStatus.assembled => const ShipmentStatusDetails.assembled(),
    ShipmentStatus.handedToCourier => ShipmentStatusDetails.handedToCourier(
      courierService: _string(data, courierServiceKey) ?? '',
    ),
    ShipmentStatus.atSortingCenter => ShipmentStatusDetails.atSortingCenter(
      centerName: _string(data, centerNameKey) ?? '',
      city: _string(data, cityKey) ?? '',
    ),
    ShipmentStatus.outForDelivery => ShipmentStatusDetails.outForDelivery(
      expectedDate: _date(data, expectedDateKey) ?? at,
    ),
    ShipmentStatus.awaitingCustomer => ShipmentStatusDetails.awaitingCustomer(
      pickupCode: _string(data, pickupCodeKey) ?? '',
      pickupAddress: _string(data, pickupAddressKey),
      windowFrom: _date(data, windowFromKey),
      windowTo: _date(data, windowToKey),
    ),
    ShipmentStatus.delivered => ShipmentStatusDetails.delivered(
      deliveredAt: _date(data, deliveredAtKey) ?? at,
    ),
  };

  static String _iso(DateTime value) => value.toUtc().toIso8601String();

  static String? _isoOrNull(DateTime? value) =>
      value == null ? null : _iso(value);

  static String? _string(Map<String, dynamic> data, String key) {
    final Object? value = data[key];
    return value is String ? value : null;
  }

  static DateTime? _date(Map<String, dynamic> data, String key) {
    final Object? value = data[key];
    return value is String ? DateTime.tryParse(value)?.toLocal() : null;
  }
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
