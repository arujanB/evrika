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

/// Данные статуса отправления. У каждого из 8 статусов свой вариант,
/// поэтому `switch` по нему заставит экран обработать каждый статус.
@freezed
sealed class ShipmentStatusDetails with _$ShipmentStatusDetails {
  const ShipmentStatusDetails._();

  /// Принят: номер и дата заказа.
  const factory ShipmentStatusDetails.accepted({
    required String orderNumber,
    required DateTime orderedAt,
  }) = AcceptedDetails;

  /// Обработан: подтверждён магазином.
  const factory ShipmentStatusDetails.processed() = ProcessedDetails;

  /// Собран на складе.
  const factory ShipmentStatusDetails.assembled() = AssembledDetails;

  /// Передан курьеру.
  const factory ShipmentStatusDetails.handedToCourier({
    required String courierService,
  }) = HandedToCourierDetails;

  /// Передан в сортировочный центр.
  const factory ShipmentStatusDetails.atSortingCenter({
    required String centerName,
    required String city,
  }) = AtSortingCenterDetails;

  /// Едет к покупателю.
  const factory ShipmentStatusDetails.outForDelivery({
    required DateTime expectedDate,
  }) = OutForDeliveryDetails;

  /// Ожидает покупателя. Самовывоз — [pickupAddress],
  /// доставка — окно [windowFrom]–[windowTo].
  const factory ShipmentStatusDetails.awaitingCustomer({
    required String pickupCode,
    String? pickupAddress,
    DateTime? windowFrom,
    DateTime? windowTo,
  }) = AwaitingCustomerDetails;

  /// Вручён.
  const factory ShipmentStatusDetails.delivered({
    required DateTime deliveredAt,
  }) = DeliveredDetails;

  /// Какому статусу соответствуют эти данные.
  ShipmentStatus get status => switch (this) {
    AcceptedDetails() => ShipmentStatus.accepted,
    ProcessedDetails() => ShipmentStatus.processed,
    AssembledDetails() => ShipmentStatus.assembled,
    HandedToCourierDetails() => ShipmentStatus.handedToCourier,
    AtSortingCenterDetails() => ShipmentStatus.atSortingCenter,
    OutForDeliveryDetails() => ShipmentStatus.outForDelivery,
    AwaitingCustomerDetails() => ShipmentStatus.awaitingCustomer,
    DeliveredDetails() => ShipmentStatus.delivered,
  };
}

/// Запись истории отправления: когда сменился статус и данные статуса.
@freezed
abstract class ShipmentHistoryEntry with _$ShipmentHistoryEntry {
  const factory ShipmentHistoryEntry({
    required DateTime at,
    required ShipmentStatusDetails details,
  }) = _ShipmentHistoryEntry;

  const ShipmentHistoryEntry._();

  ShipmentStatus get status => details.status;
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

  const Shipment._();

  bool get isDelivered => status == ShipmentStatus.delivered;

  /// Последняя запись истории для статуса [value], если он уже был.
  ShipmentHistoryEntry? entryFor(ShipmentStatus value) {
    for (final ShipmentHistoryEntry e in history.reversed) {
      if (e.status == value) return e;
    }
    return null;
  }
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

    /// Адрес магазина самовывоза — снимок на момент заказа.
    String? storeAddress,

    /// Адрес доставки. Только при [DeliveryType.delivery].
    String? address,
    required int total,
    @Default(<Shipment>[]) List<Shipment> shipments,
  }) = _Order;

  const Order._();

  /// Сколько отправлений уже вручено.
  int get deliveredShipments => shipments.where((s) => s.isDelivered).length;

  /// Заказ вручён, когда вручены все его отправления.
  bool get isDelivered =>
      shipments.isNotEmpty && deliveredShipments == shipments.length;
}
