import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order.dart';
import '../entities/app_notification.dart';
import '../entities/notification_draft.dart';
import '../entities/notification_kind.dart';
import '../repositories/notification_repository.dart';

/// Заказ создан → уведомление `order_created` его владельцу.
///
/// Вызывается без ожидания (`unawaited`): ошибка не мешает заказу
/// или оплате, просто уведомления не будет.
@injectable
class NotifyOrderCreated {
  const NotifyOrderCreated(this._repository);

  final NotificationRepository _repository;

  Future<Result<AppNotification>> call(Order order) => _repository.create(
    NotificationDraft(
      userId: order.userId,
      kind: NotificationKind.orderCreated,
      orderId: order.id,
    ),
  );
}
