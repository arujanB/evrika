import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/watch_network_status.dart';
import 'package:evrika_shop/features/notifications/domain/entities/app_notification.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_draft.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_kind.dart';
import 'package:evrika_shop/features/notifications/domain/repositories/notification_repository.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/fetch_notifications.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/mark_notification_read.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/watch_notifications_changes.dart';
import 'package:evrika_shop/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'test_catalog.dart';

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

/// [NotificationsCubit] поверх [repository].
NotificationsCubit buildTestNotificationsCubitWith(
  NotificationRepository repository, {
  WatchNetworkStatus? watchNetworkStatus,
}) => NotificationsCubit(
  FetchNotifications(repository),
  MarkNotificationRead(repository),
  WatchNotificationsChanges(repository),
  watchNetworkStatus ?? testWatchNetworkStatus(),
);

/// Cubit для тестов всего приложения: сервер отдаёт [notifications]
/// любому пользователю, PUT прочтения проходит. Без [notifications]
/// сервер «недоступен».
NotificationsCubit buildTestNotificationsCubit({
  List<AppNotification>? notifications,
}) {
  registerFallbackValue(testNotification());
  final repository = MockNotificationRepository();
  when(repository.watchChanges).thenAnswer((_) => const Stream.empty());
  when(() => repository.fetchNotifications(any())).thenAnswer(
    (_) async => notifications == null
        ? const Err(NetworkFailure())
        : Success(notifications),
  );
  when(() => repository.markAsRead(any())).thenAnswer(
    (i) async => Success(
      (i.positionalArguments.single as AppNotification).copyWith(isRead: true),
    ),
  );
  return buildTestNotificationsCubitWith(repository);
}

/// Уведомление для тестов: акция пользователя 1.
AppNotification testNotification({
  String id = '1',
  bool isRead = false,
  NotificationKind kind = NotificationKind.promo,
  String? link,
  String? orderId,
}) => AppNotification(
  id: id,
  userId: 1,
  kind: kind,
  createdAt: DateTime(2026, 12, 12, 9),
  isRead: isRead,
  link: link,
  orderId: orderId,
);

/// Репозиторий уведомлений, который просто принимает POST — для cubit-ов,
/// создающих уведомления. Проверить вызов: `verify(() => sink.create(...))`.
MockNotificationRepository notificationsSink() {
  registerFallbackValue(
    const NotificationDraft(userId: 0, kind: NotificationKind.promo),
  );
  final repository = MockNotificationRepository();
  when(() => repository.create(any()))
      .thenAnswer((_) async => Success(testNotification()));
  return repository;
}
