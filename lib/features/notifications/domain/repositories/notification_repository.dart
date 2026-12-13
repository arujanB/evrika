import '../../../../core/error/result.dart';
import '../entities/app_notification.dart';
import '../entities/notification_draft.dart';

/// Уведомления пользователя (ресурс mockapi `/content`, `type=notification`).
abstract interface class NotificationRepository {
  /// Уведомления [userId], новые сверху. Нет ни одного → пустой список.
  Future<Result<List<AppNotification>>> fetchNotifications(int userId);

  /// Отметить прочитанным. Возвращает уведомление с `isRead: true`.
  Future<Result<AppNotification>> markAsRead(AppNotification notification);

  /// Создать уведомление. После успеха сообщает в [watchChanges].
  Future<Result<AppNotification>> create(NotificationDraft draft);

  /// Уведомления изменились у нас в приложении (создано новое).
  Stream<void> watchChanges();
}
