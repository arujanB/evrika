import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../ui_kit/ui_kit.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';

/// Колокольчик для AppBar со счётчиком непрочитанных.
///
/// `BlocSelector` перестраивает кнопку, только когда меняется число.
class NotificationsBell extends StatelessWidget {
  const NotificationsBell({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocSelector<NotificationsCubit, NotificationsState, int>(
      selector: (state) => state.unreadCount,
      builder: (context, unread) => IconButton(
        tooltip: l10n.notificationsTitle,
        // push: список поверх вкладок, «назад» вернёт на главную.
        onPressed: () => context.push(AppRoutes.notifications),
        icon: CountBadge(
          count: unread,
          child: Icon(
            unread > 0
                ? Icons.notifications_active_outlined
                : Icons.notifications_outlined,
          ),
        ),
      ),
    );
  }
}
