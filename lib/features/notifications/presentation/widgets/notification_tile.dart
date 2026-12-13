import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_kind.dart';
import 'notification_l10n.dart';

/// Строка списка уведомлений. Непрочитанное — жирный заголовок,
/// фон `primaryContainer` и точка справа.
class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  static IconData _icon(NotificationKind kind) => switch (kind) {
    NotificationKind.orderCreated => Icons.receipt_long_outlined,
    NotificationKind.paymentSucceeded => Icons.check_circle_outline,
    NotificationKind.paymentFailed => Icons.error_outline,
    NotificationKind.shipmentStatus => Icons.local_shipping_outlined,
    NotificationKind.promo => Icons.local_offer_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final bool unread = !notification.isRead;
    return ListTile(
      onTap: onTap,
      tileColor: unread
          ? colors.primaryContainer.withValues(alpha: 0.35)
          : null,
      leading: Icon(_icon(notification.kind), color: colors.primary),
      title: Text(
        notificationTitle(l10n, notification),
        style: unread ? const TextStyle(fontWeight: FontWeight.bold) : null,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(notificationBody(l10n, notification)),
          const SizedBox(height: 4),
          Text(
            l10n.notificationDate(notification.createdAt),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
      trailing: unread
          ? Semantics(
              label: l10n.notificationsUnread,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}
