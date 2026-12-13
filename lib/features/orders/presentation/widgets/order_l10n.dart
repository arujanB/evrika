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
