import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_context.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';
import '../cubit/order_details_cubit.dart';
import '../cubit/order_details_state.dart';
import '../widgets/order_l10n.dart';
import '../widgets/payment_status_chip.dart';
import '../widgets/shipment_card.dart';

/// Экран заказа: сводка, кнопка «Оплатить» для неоплаченного заказа
/// и отправления с лентой статусов. [OrderDetailsCubit] даёт роутер.
class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key, required this.orderId});

  final String orderId;

  /// Неоплаченный заказ — на существующий экран оплаты его способом.
  /// `push`: «назад» с оплаты вернёт к заказу.
  static void _pay(BuildContext context, Order order) {
    switch (order.paymentMethod) {
      case PaymentMethod.card:
        context.push(AppRoutes.checkoutCard(order.id, repay: true));
      case PaymentMethod.qr:
        context.push(AppRoutes.checkoutQr(order.id, repay: true));
      case PaymentMethod.cash:
        // Оплата при получении: платить заранее нечего.
        break;
    }
  }

  static bool _canPay(Order order) =>
      order.status == OrderStatus.awaitingPayment &&
      order.paymentMethod != PaymentMethod.cash;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.orderNumber(orderId))),
      body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          final cubit = context.read<OrderDetailsCubit>();
          final Order? order = state.order;
          if (order == null) {
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: cubit.retry,
              );
            }
            return const LoadingView();
          }
          return Column(
            children: [
              if (state.isOffline) OfflineBanner(updatedAt: state.updatedAt),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    children: [
                      _OrderSummary(order: order),
                      if (_canPay(order)) ...[
                        const SizedBox(height: 12),
                        PrimaryButton(
                          label: l10n.orderPay,
                          onPressed: () => _pay(context, order),
                        ),
                      ],
                      for (final Shipment s in order.shipments) ...[
                        const SizedBox(height: 16),
                        ShipmentCard(orderId: order.id, shipment: s),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Дата, сумма, оплата, способ получения и сколько вручено.
class _OrderSummary extends StatelessWidget {
  const _OrderSummary({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final TextStyle? muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.orderCreatedAt(order.createdAt), style: muted),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.cartTotal,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                Text(
                  l10n.priceTenge(order.total),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            PaymentStatusChip(order: order),
            const SizedBox(height: 8),
            Text(
              l10n.orderPaymentMethodInfo(
                paymentMethodLabel(l10n, order.paymentMethod),
              ),
            ),
            Text(receiveMethodLabel(l10n, order)),
            const SizedBox(height: 8),
            Text(
              deliveryProgressLabel(l10n, order),
              style: theme.textTheme.titleSmall?.copyWith(
                color: order.isDelivered ? context.appColors.success : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
