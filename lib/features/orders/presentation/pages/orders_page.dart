import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/orders_state.dart';
import '../widgets/order_card.dart';

/// Вкладка «Заказы». [OrdersCubit] даёт роутер.
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Сменился пользователь (вышли и вошли другим) — грузим его заказы.
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, auth) {
        final cubit = context.read<OrdersCubit>();
        switch (auth) {
          case Authenticated(:final user) when user.id != cubit.state.userId:
            cubit.load(user.id);
          case Unauthenticated():
            cubit.reset();
          default:
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.navOrders)),
        body: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            final cubit = context.read<OrdersCubit>();
            if (state.orders.isEmpty && !state.isLoaded) {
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
                    child: state.orders.isEmpty
                        ? _ScrollableEmpty(message: l10n.ordersEmpty)
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            itemCount: state.orders.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final order = state.orders[index];
                              return OrderCard(
                                order: order,
                                // go: заказ откроется внутри вкладки,
                                // «назад» вернёт к списку.
                                onTap: () => context.go(
                                  AppRoutes.orderDetails(order.id),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Пустое состояние внутри прокрутки: чтобы pull-to-refresh работал
/// и тогда, когда заказов ещё нет.
class _ScrollableEmpty extends StatelessWidget {
  const _ScrollableEmpty({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: constraints.maxHeight,
          child: EmptyView(message: message, icon: Icons.receipt_long_outlined),
        ),
      ),
    );
  }
}
