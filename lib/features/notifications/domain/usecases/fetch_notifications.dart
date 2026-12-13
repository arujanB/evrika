import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_notification.dart';
import '../repositories/notification_repository.dart';

/// Уведомления пользователя с сервера, новые сверху.
@injectable
class FetchNotifications {
  const FetchNotifications(this._repository);

  final NotificationRepository _repository;

  Future<Result<List<AppNotification>>> call(int userId) =>
      _repository.fetchNotifications(userId);
}
