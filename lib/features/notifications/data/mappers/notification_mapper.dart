import '../../../../core/network/content/content_record_dto.dart';
import '../../../orders/data/mappers/order_mapper.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_kind.dart';
import '../models/notification_data_dto.dart';

/// Строки `kind` в JSON и обратно.
abstract final class NotificationCodes {
  static String kind(NotificationKind value) => switch (value) {
    NotificationKind.orderCreated => 'order_created',
    NotificationKind.paymentSucceeded => 'payment_succeeded',
    NotificationKind.paymentFailed => 'payment_failed',
    NotificationKind.shipmentStatus => 'shipment_status',
    NotificationKind.promo => 'promo',
  };

  /// `null` — незнакомый вид: текста для него в ARB нет, не показываем.
  static NotificationKind? parseKind(String raw) {
    for (final NotificationKind k in NotificationKind.values) {
      if (kind(k) == raw) return k;
    }
    return null;
  }
}

extension NotificationRecordMapper on ContentRecordDto {
  /// `null` — запись не показываем: незнакомый `kind` или `key` не число.
  AppNotification? toNotification() {
    final NotificationDataDto dto = NotificationDataDto.fromJson(data);
    final NotificationKind? kind = NotificationCodes.parseKind(dto.kind);
    final int? userId = int.tryParse(key);
    if (kind == null || userId == null) return null;
    final String? status = dto.status;
    return AppNotification(
      id: id,
      userId: userId,
      kind: kind,
      // Без даты — в самый низ списка, но не роняем.
      createdAt:
          DateTime.tryParse(createdAt ?? '')?.toLocal() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      isRead: dto.isRead,
      link: dto.link,
      orderId: dto.orderId,
      shipmentId: dto.shipmentId,
      status: status == null ? null : OrderCodes.parseShipmentStatus(status),
    );
  }
}

extension NotificationToDataMapper on AppNotification {
  /// Полный `data` записи: PUT заменяет его целиком.
  NotificationDataDto toDataDto() {
    final status = this.status;
    return NotificationDataDto(
      kind: NotificationCodes.kind(kind),
      link: link,
      orderId: orderId,
      shipmentId: shipmentId,
      status: status == null ? null : OrderCodes.shipmentStatus(status),
      isRead: isRead,
    );
  }
}
