import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../orders/presentation/widgets/order_l10n.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_kind.dart';

/// Тексты уведомления по виду: сервер хранит только `kind` и данные,
/// а слова берутся из ARB на языке приложения.
String notificationTitle(AppLocalizations l10n, AppNotification n) {
  final String orderId = n.orderId ?? '—';
  return switch (n.kind) {
    NotificationKind.orderCreated => l10n.notificationOrderCreatedTitle(
      orderId,
    ),
    NotificationKind.paymentSucceeded => l10n.notificationPaymentSucceededTitle(
      orderId,
    ),
    NotificationKind.paymentFailed => l10n.notificationPaymentFailedTitle(
      orderId,
    ),
    NotificationKind.shipmentStatus => _shipmentTitle(l10n, n),
    NotificationKind.promo => l10n.notificationPromoTitle,
  };
}

String notificationBody(AppLocalizations l10n, AppNotification n) =>
    switch (n.kind) {
      NotificationKind.orderCreated => l10n.notificationOrderCreatedBody,
      NotificationKind.paymentSucceeded =>
        l10n.notificationPaymentSucceededBody,
      NotificationKind.paymentFailed => l10n.notificationPaymentFailedBody,
      NotificationKind.shipmentStatus => l10n.notificationShipmentStatusBody,
      NotificationKind.promo => l10n.notificationPromoBody,
    };

/// Номер отправления как на экране заказа: `12-1`.
String _shipmentTitle(AppLocalizations l10n, AppNotification n) {
  final String? orderId = n.orderId;
  final String? shipmentId = n.shipmentId;
  final String shipment = orderId != null && shipmentId != null
      ? '$orderId-$shipmentId'
      : (orderId ?? '—');
  final status = n.status;
  return status == null
      ? l10n.notificationShipmentUpdatedTitle(shipment)
      : l10n.notificationShipmentStatusTitle(
          shipment,
          shipmentStatusTitle(l10n, status),
        );
}
