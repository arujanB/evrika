import 'package:injectable/injectable.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';
import '../mappers/order_mapper.dart';
import '../models/order_dto.dart';
import 'demo_logistics.dart';

/// Имитация логистики вместо сервера (README, «Имитация логистики»).
///
/// При каждом обновлении заказа репозиторий спрашивает [advance], не пора ли
/// сдвинуть отправления. Правила:
/// - двигаются только отправления оплаченного заказа (или с оплатой
///   при получении: иначе такой заказ никогда бы не поехал);
/// - отправление сдвигается на **один** статус, если с прошлой записи
///   истории прошло не меньше [stepInterval];
/// - новая запись истории получает правдоподобные демо-данные статуса;
/// - все отправления вручены → заказ `completed`, а при оплате
///   при получении он заодно становится оплаченным.
@lazySingleton
class LogisticsSimulator {
  const LogisticsSimulator();

  static const Duration stepInterval = Duration(seconds: 20);

  /// Заказ со сдвинутыми отправлениями или `null`, если менять нечего.
  OrderDto? advance(OrderDto order, DateTime now) {
    if (!_canMove(order)) return null;
    bool changed = false;
    final List<ShipmentDto> shipments = [];
    for (final ShipmentDto s in order.shipments) {
      final ShipmentDto? moved = _advanceShipment(order, s, now);
      if (moved != null) changed = true;
      shipments.add(moved ?? s);
    }
    if (!changed) return null;

    final String delivered = OrderCodes.shipmentStatus(
      ShipmentStatus.delivered,
    );
    final bool allDelivered = shipments.every((s) => s.status == delivered);
    if (!allDelivered) return order.copyWith(shipments: shipments);
    return order.copyWith(
      shipments: shipments,
      status: OrderCodes.orderStatus(OrderStatus.completed),
      // Наличные: оплата при вручении последнего отправления.
      paymentStatus: OrderCodes.paymentStatus(PaymentStatus.paid),
    );
  }

  static bool _canMove(OrderDto order) {
    final String status = order.status;
    if (status == OrderCodes.orderStatus(OrderStatus.cancelled) ||
        status == OrderCodes.orderStatus(OrderStatus.completed)) {
      return false;
    }
    return order.paymentStatus ==
            OrderCodes.paymentStatus(PaymentStatus.paid) ||
        order.paymentMethod == OrderCodes.paymentMethod(PaymentMethod.cash);
  }

  ShipmentDto? _advanceShipment(
    OrderDto order,
    ShipmentDto shipment,
    DateTime now,
  ) {
    final ShipmentStatus? next = OrderCodes.parseShipmentStatus(shipment.status)
        .next;
    if (next == null) return null;
    final DateTime last = shipment.history.isEmpty
        ? order.createdAt
        : shipment.history.last.at;
    if (now.difference(last) < stepInterval) return null;

    final String code = OrderCodes.shipmentStatus(next);
    return shipment.copyWith(
      status: code,
      history: [
        ...shipment.history,
        ShipmentHistoryDto(
          status: code,
          at: now.toUtc(),
          data: ShipmentDetailsCodec.toData(
            _details(next, order, shipment, now),
          ),
        ),
      ],
    );
  }

  /// Демо-данные для статуса [status].
  static ShipmentStatusDetails _details(
    ShipmentStatus status,
    OrderDto order,
    ShipmentDto shipment,
    DateTime now,
  ) {
    final int seed = DemoLogistics.seed(order.id ?? '', shipment.id);
    switch (status) {
      case ShipmentStatus.accepted:
        return ShipmentStatusDetails.accepted(
          orderNumber: order.id ?? '',
          orderedAt: order.createdAt,
        );
      case ShipmentStatus.processed:
        return const ShipmentStatusDetails.processed();
      case ShipmentStatus.assembled:
        return const ShipmentStatusDetails.assembled();
      case ShipmentStatus.handedToCourier:
        return ShipmentStatusDetails.handedToCourier(
          courierService: DemoLogistics.courierService(seed),
        );
      case ShipmentStatus.atSortingCenter:
        final (String name, String city) = DemoLogistics.sortingCenter(
          shipment.dcId,
        );
        return ShipmentStatusDetails.atSortingCenter(
          centerName: name,
          city: city,
        );
      case ShipmentStatus.outForDelivery:
        final DateTime local = now.toLocal();
        return ShipmentStatusDetails.outForDelivery(
          expectedDate: DateTime(local.year, local.month, local.day + 1),
        );
      case ShipmentStatus.awaitingCustomer:
        final String code = DemoLogistics.pickupCode(seed);
        if (order.deliveryType ==
            OrderCodes.deliveryType(DeliveryType.delivery)) {
          final DateTime from = _nextFullHour(now)
              .add(DemoLogistics.windowDelay);
          return ShipmentStatusDetails.awaitingCustomer(
            pickupCode: code,
            windowFrom: from,
            windowTo: from.add(DemoLogistics.windowLength),
          );
        }
        return ShipmentStatusDetails.awaitingCustomer(
          pickupCode: code,
          pickupAddress: order.storeAddress,
        );
      case ShipmentStatus.delivered:
        return ShipmentStatusDetails.delivered(deliveredAt: now);
    }
  }

  /// 14:05 → 15:00, 15:00 → 15:00.
  static DateTime _nextFullHour(DateTime time) {
    final DateTime local = time.toLocal();
    final DateTime hour = DateTime(
      local.year,
      local.month,
      local.day,
      local.hour,
    );
    return hour == local ? hour : hour.add(const Duration(hours: 1));
  }
}
