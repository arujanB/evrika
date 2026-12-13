import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_notification.dart';
import '../repositories/notification_repository.dart';

/// Отметить уведомление прочитанным. Уже прочитанное — без запроса.
@injectable
class MarkNotificationRead {
  const MarkNotificationRead(this._repository);

  final NotificationRepository _repository;

  Future<Result<AppNotification>> call(AppNotification notification) =>
      notification.isRead
      ? Future.value(Success(notification))
      : _repository.markAsRead(notification);
}
