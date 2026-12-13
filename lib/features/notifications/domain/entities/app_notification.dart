import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../orders/domain/entities/order_enums.dart';
import 'notification_kind.dart';

part 'app_notification.freezed.dart';

/// Уведомление пользователя. Название `AppNotification`: `Notification`
/// уже есть во Flutter (уведомления прокрутки и т. п.).
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required int userId,
    required NotificationKind kind,
    required DateTime createdAt,
    @Default(false) bool isRead,

    /// Куда ведёт тап (`/catalog/tv`). Если нет — ведём на [orderId].
    String? link,
    String? orderId,
    String? shipmentId,

    /// Новый статус отправления для [NotificationKind.shipmentStatus].
    ShipmentStatus? status,
  }) = _AppNotification;
}
