import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/theme_context.dart';
import '../../../../core/utils/countdown.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../orders/domain/entities/order.dart';
import '../../domain/entities/checkout_config.dart';
import '../../domain/qr_payload.dart';
import '../cubit/qr_payment_cubit.dart';
import '../cubit/qr_payment_state.dart';
import '../widgets/payment_messages.dart';

/// Оплата по QR. [QrPaymentCubit] даёт роутер; при уходе с экрана
/// cubit закрывается, и таймеры с опросом останавливаются.
class QrPaymentPage extends StatelessWidget {
  const QrPaymentPage({super.key, required this.orderId, this.repay = false});

  final String orderId;

  /// Оплата со страницы заказа (`?repay=1`): корзину не трогаем,
  /// после оплаты идём к заказу.
  final bool repay;

  Future<void> _onPaid(BuildContext context) async {
    final router = GoRouter.of(context);
    if (repay) {
      router.go(AppRoutes.orderDetails(orderId));
      return;
    }
    await context.read<CartCubit>().clear();
    router.go(AppRoutes.checkoutSuccess(orderId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.qrTitle)),
      body: BlocConsumer<QrPaymentCubit, QrPaymentState>(
        listenWhen: (previous, current) =>
            current.stage != previous.stage ||
            current.failure != previous.failure,
        listener: (context, state) {
          if (state.stage == QrPaymentStage.paid) {
            _onPaid(context);
          } else if ((state.stage, state.failure) case (
            QrPaymentStage.expired,
            final Failure failure?,
          )) {
            // «Повторить» не удался.
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(paymentFailureText(l10n, failure))),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<QrPaymentCubit>();
          final Order? order = state.order;
          final CheckoutConfig? config = state.config;
          return switch (state.stage) {
            QrPaymentStage.loading ||
            QrPaymentStage.paid => const LoadingView(),
            QrPaymentStage.error => ErrorView(
              message: switch (state.failure) {
                final Failure failure => failureMessage(l10n, failure),
                null => l10n.errorGeneric,
              },
              onRetry: () => cubit.start(orderId),
            ),
            QrPaymentStage.expired => _Expired(
              isRestarting: state.isRestarting,
              onRetry: cubit.retry,
            ),
            QrPaymentStage.waiting when order != null && config != null =>
              _Waiting(
                order: order,
                config: config,
                remaining: state.remaining,
              ),
            QrPaymentStage.waiting => const LoadingView(),
          };
        },
      ),
    );
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting({
    required this.order,
    required this.config,
    required this.remaining,
  });

  final Order order;
  final CheckoutConfig config;
  final Duration remaining;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = context.appColors;
    final double progress =
        remaining.inMilliseconds / config.qrTimeout.inMilliseconds;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          l10n.cardPayAmount(l10n.priceTenge(order.total)),
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.qrScanHint,
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: QrImageView(
              data: qrPaymentPayload(order.id),
              size: 240,
              backgroundColor: colors.qrBackground,
              eyeStyle: QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: colors.qrForeground,
              ),
              dataModuleStyle: QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: colors.qrForeground,
              ),
              semanticsLabel: l10n.qrSemantics(order.id),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          l10n.qrTimeLeft(formatCountdown(remaining)),
          style: theme.textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: progress.clamp(0, 1)),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 8),
            // Flexible: длинный текст (особенно на kk) переносится,
            // а не вылезает за край экрана.
            Flexible(
              child: Text(l10n.qrWaiting, style: theme.textTheme.bodyMedium),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          l10n.qrDemoHint(config.qrAutoPayDelay.inSeconds),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _Expired extends StatelessWidget {
  const _Expired({required this.isRestarting, required this.onRetry});

  final bool isRestarting;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return EmptyView(
      message: l10n.qrExpired,
      icon: Icons.timer_off_outlined,
      action: SizedBox(
        width: 240,
        child: PrimaryButton(
          label: l10n.commonRetry,
          isLoading: isRestarting,
          onPressed: onRetry,
        ),
      ),
    );
  }
}
