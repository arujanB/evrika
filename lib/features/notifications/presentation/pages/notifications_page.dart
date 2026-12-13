import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_link_navigation.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../../domain/entities/app_notification.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';
import '../widgets/notification_tile.dart';

/// Список уведомлений. Cubit общий на приложение (его же читает
/// колокольчик), при открытии экрана список перечитывается.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationsCubit>().refresh();
  }

  /// Отметить прочитанным и перейти: по ссылке, иначе — к заказу.
  void _open(AppNotification notification) {
    final cubit = context.read<NotificationsCubit>();
    // Messenger приложения живёт дольше этого экрана: SnackBar покажется,
    // даже если мы уже ушли к заказу.
    final messenger = ScaffoldMessenger.of(context);
    final String failedText = AppLocalizations.of(context)
        .notificationsMarkReadFailed;
    cubit.open(notification).then((ok) {
      if (!ok) messenger.showSnackBar(SnackBar(content: Text(failedText)));
    });
    if (openAppLink(context, notification.link)) return;
    final String? orderId = notification.orderId;
    if (orderId != null) context.go(AppRoutes.orderDetails(orderId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.notificationsTitle)),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          final cubit = context.read<NotificationsCubit>();
          if (state.items.isEmpty) {
            if (state.isLoading) return const LoadingView();
            if (state.failure case final failure?) {
              return ErrorView(
                message: failureMessage(l10n, failure),
                onRetry: cubit.refresh,
              );
            }
            return EmptyView(
              message: l10n.notificationsEmpty,
              icon: Icons.notifications_none,
            );
          }
          return Column(
            children: [
              if (state.isOffline) const OfflineBanner(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: cubit.refresh,
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: state.items.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final AppNotification n = state.items[index];
                      return NotificationTile(
                        notification: n,
                        onTap: () => _open(n),
                      );
                    },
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
