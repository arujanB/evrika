import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/app_notification.dart';

part 'notifications_state.freezed.dart';

/// Уведомления вошедшего пользователя. Одно состояние на всё приложение:
/// его видят и колокольчик (счётчик), и экран списка.
@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    /// Чьи уведомления. `null` — гость: список пуст, запросов нет.
    int? userId,
    @Default(<AppNotification>[]) List<AppNotification> items,
    @Default(false) bool isLoading,

    /// Ошибка, когда показать нечего.
    Failure? failure,

    /// Последний запрос не дошёл до сервера.
    @Default(false) bool isOffline,
  }) = _NotificationsState;

  const NotificationsState._();

  int get unreadCount => items.where((n) => !n.isRead).length;
}
