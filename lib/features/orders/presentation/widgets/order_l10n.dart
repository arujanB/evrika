import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_context.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';

/// Подпись статуса оплаты заказа.
String paymentStatusLabel(AppLocalizations l10n, Order order) {
  if (order.status == OrderStatus.cancelled) return l10n.orderStatusCancelled;
  return switch (order.paymentStatus) {
    PaymentStatus.paid => l10n.paymentStatusPaid,
    PaymentStatus.pending when order.paymentMethod == PaymentMethod.cash =>
      l10n.paymentStatusOnDelivery,
    PaymentStatus.pending => l10n.paymentStatusPending,
    PaymentStatus.failed => l10n.paymentStatusFailed,
    PaymentStatus.expired => l10n.paymentStatusExpired,
  };
}

/// Цвет статуса оплаты: оплачен — успех, ждёт — предупреждение,
/// не прошла / истекла / отменён — ошибка.
Color paymentStatusColor(BuildContext context, Order order) {
  final colors = context.appColors;
  final Color error = Theme.of(context).colorScheme.error;
  if (order.status == OrderStatus.cancelled) return error;
  return switch (order.paymentStatus) {
    PaymentStatus.paid => colors.success,
    PaymentStatus.pending => colors.warning,
    PaymentStatus.failed || PaymentStatus.expired => error,
  };
}

/// «Заказ вручён» или «Вручено N из M отправлений».
String deliveryProgressLabel(AppLocalizations l10n, Order order) =>
    order.isDelivered
    ? l10n.orderDelivered
    : l10n.orderShipmentsDelivered(
        order.deliveredShipments,
        order.shipments.length,
      );

/// Название статуса отправления.
String shipmentStatusTitle(AppLocalizations l10n, ShipmentStatus status) =>
    switch (status) {
      ShipmentStatus.accepted => l10n.shipmentStatusAccepted,
      ShipmentStatus.processed => l10n.shipmentStatusProcessed,
      ShipmentStatus.assembled => l10n.shipmentStatusAssembled,
      ShipmentStatus.handedToCourier => l10n.shipmentStatusHandedToCourier,
      ShipmentStatus.atSortingCenter => l10n.shipmentStatusAtSortingCenter,
      ShipmentStatus.outForDelivery => l10n.shipmentStatusOutForDelivery,
      ShipmentStatus.awaitingCustomer => l10n.shipmentStatusAwaitingCustomer,
      ShipmentStatus.delivered => l10n.shipmentStatusDelivered,
    };

/// Строки с данными статуса. Код получения сюда не входит:
/// лента показывает его отдельно, крупно.
List<String> shipmentDetailLines(
  AppLocalizations l10n,
  ShipmentStatusDetails details,
) => switch (details) {
  AcceptedDetails(:final orderNumber, :final orderedAt) => [
    l10n.shipmentAcceptedInfo(orderNumber, orderedAt),
  ],
  ProcessedDetails() => [l10n.shipmentProcessedInfo],
  AssembledDetails() => [l10n.shipmentAssembledInfo],
  HandedToCourierDetails(:final courierService) => [
    if (courierService.isNotEmpty) l10n.shipmentCourierInfo(courierService),
  ],
  AtSortingCenterDetails(:final centerName, :final city) => [
    if (centerName.isNotEmpty) l10n.shipmentSortingCenterInfo(centerName, city),
  ],
  OutForDeliveryDetails(:final expectedDate) => [
    l10n.shipmentExpectedDateInfo(expectedDate),
  ],
  AwaitingCustomerDetails(
    :final pickupAddress,
    :final windowFrom,
    :final windowTo,
  ) =>
    [
      if (pickupAddress != null) l10n.shipmentPickupAddress(pickupAddress),
      if ((windowFrom, windowTo) case (final DateTime from, final DateTime to))
        l10n.shipmentDeliveryWindow(from, to),
    ],
  DeliveredDetails(:final deliveredAt) => [
    l10n.shipmentDeliveredInfo(deliveredAt),
  ],
};
