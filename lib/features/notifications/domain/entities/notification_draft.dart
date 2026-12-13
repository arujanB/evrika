import 'package:freezed_annotation/freezed_annotation.dart';

import 'notification_kind.dart';

part 'notification_draft.freezed.dart';

/// Новое уведомление: что создать. `id` и время назначит data-слой.
@freezed
abstract class NotificationDraft with _$NotificationDraft {
  const factory NotificationDraft({
    required int userId,
    required NotificationKind kind,
    String? orderId,
    String? link,
  }) = _NotificationDraft;
}
