import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/usecases/fetch_notifications.dart';
import '../../domain/usecases/mark_notification_read.dart';
import '../../domain/usecases/watch_notifications_changes.dart';
import 'notifications_state.dart';

/// Уведомления пользователя: счётчик на колокольчике и экран списка.
///
/// Живёт всё время работы приложения (как `CartCubit`). Кто вошёл,
/// сообщает `NotificationsSync`: [load] при входе, [reset] при выходе.
/// Обновляется сам, когда появилась сеть и когда в приложении создано
/// новое уведомление.
@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(
    this._fetch,
    this._markRead,
    WatchNotificationsChanges watchChanges,
    WatchNetworkStatus watchNetwork,
  ) : super(const NotificationsState()) {
    _subscriptions = [
      watchChanges().listen((_) => refresh()),
      watchNetwork().listen((online) {
        if (online && state.isOffline) refresh();
      }),
    ];
  }

  final FetchNotifications _fetch;
  final MarkNotificationRead _markRead;
  late final List<StreamSubscription<Object?>> _subscriptions;

  /// Пользователь [userId] вошёл (или уже был в сессии при запуске).
  Future<void> load(int userId) async {
    if (state.userId != userId) {
      // Другой пользователь — чужие уведомления не показываем ни на миг.
      emit(NotificationsState(userId: userId));
    }
    await refresh();
  }

  /// Перечитать с сервера: открыли экран, потянули вниз, сеть появилась.
  Future<void> refresh() async {
    final int? userId = state.userId;
    if (userId == null || state.isLoading) return;
    emit(state.copyWith(isLoading: true, failure: null));
    final result = await _fetch(userId);
    // Пока шёл запрос, пользователь вышел или сменился — ответ не наш.
    if (isClosed || state.userId != userId) return;
    switch (result) {
      case Success(:final value):
        emit(NotificationsState(userId: userId, items: value));
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            isOffline: failure is NetworkFailure,
            failure: state.items.isEmpty ? failure : null,
          ),
        );
    }
  }

  /// Вышли из аккаунта.
  void reset() => emit(const NotificationsState());

  /// Открыли уведомление: сразу показываем прочитанным (счётчик падает
  /// без ожидания сети), затем PUT. Не получилось — возвращаем как было
  /// и отдаём `false`, экран покажет SnackBar.
  Future<bool> open(AppNotification notification) async {
    if (notification.isRead) return true;
    _replace(notification.copyWith(isRead: true));
    final result = await _markRead(notification);
    if (isClosed) return false;
    switch (result) {
      case Success(:final value):
        _replace(value);
        return true;
      case Err():
        _replace(notification);
        return false;
    }
  }

  void _replace(AppNotification notification) {
    emit(
      state.copyWith(
        items: [
          for (final n in state.items)
            n.id == notification.id ? notification : n,
        ],
      ),
    );
  }

  @override
  Future<void> close() async {
    for (final s in _subscriptions) {
      await s.cancel();
    }
    return super.close();
  }
}
