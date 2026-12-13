import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_notification.dart';
import '../entities/notification_draft.dart';
import '../repositories/notification_repository.dart';

/// Создать уведомление (`order_created`, `payment_succeeded`).
@injectable
class CreateNotification {
  const CreateNotification(this._repository);

  final NotificationRepository _repository;

  Future<Result<AppNotification>> call(NotificationDraft draft) =>
      _repository.create(draft);
}
