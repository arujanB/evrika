import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/notifications/domain/entities/app_notification.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_draft.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_kind.dart';
import 'package:evrika_shop/features/notifications/domain/repositories/notification_repository.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/create_notification.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/fetch_notifications.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/mark_notification_read.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_order_created.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_payment_succeeded.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/watch_notifications_changes.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements NotificationRepository {}

final _unread = AppNotification(
  id: '1',
  userId: 1,
  kind: NotificationKind.promo,
  createdAt: DateTime(2026, 12, 12),
);

void main() {
  late _MockRepository repository;

  setUpAll(() {
    registerFallbackValue(_unread);
    registerFallbackValue(
      const NotificationDraft(userId: 0, kind: NotificationKind.promo),
    );
  });

  setUp(() => repository = _MockRepository());

  test('FetchNotifications отдаёт ответ репозитория', () async {
    when(() => repository.fetchNotifications(1))
        .thenAnswer((_) async => Success([_unread]));

    final result = await FetchNotifications(repository)(1);

    expect((result as Success).value, [_unread]);
  });

  group('MarkNotificationRead', () {
    test('непрочитанное → запрос', () async {
      final read = _unread.copyWith(isRead: true);
      when(() => repository.markAsRead(_unread))
          .thenAnswer((_) async => Success(read));

      final result = await MarkNotificationRead(repository)(_unread);

      expect((result as Success).value, read);
    });

    test('уже прочитанное → без запроса', () async {
      final read = _unread.copyWith(isRead: true);

      final result = await MarkNotificationRead(repository)(read);

      expect((result as Success).value, read);
      verifyNever(() => repository.markAsRead(any()));
    });
  });

  test('CreateNotification передаёт черновик репозиторию', () async {
    const draft = NotificationDraft(
      userId: 1,
      kind: NotificationKind.paymentSucceeded,
      orderId: '12',
    );
    when(() => repository.create(draft))
        .thenAnswer((_) async => const Err(NetworkFailure()));

    final result = await CreateNotification(repository)(draft);

    expect((result as Err).failure, isA<NetworkFailure>());
    verify(() => repository.create(draft)).called(1);
  });

  test('WatchNotificationsChanges отдаёт стрим репозитория', () {
    const stream = Stream<void>.empty();
    when(repository.watchChanges).thenAnswer((_) => stream);

    expect(WatchNotificationsChanges(repository)(), same(stream));
  });

  group('уведомления о заказе: владельцу заказа, с его номером', () {
    final order = Order(
      id: '12',
      userId: 7,
      createdAt: DateTime(2026, 12, 12),
      status: OrderStatus.awaitingPayment,
      paymentMethod: PaymentMethod.card,
      paymentStatus: PaymentStatus.pending,
      deliveryType: DeliveryType.pickup,
      total: 100,
    );

    setUp(() {
      when(() => repository.create(any()))
          .thenAnswer((_) async => Success(_unread));
    });

    test('NotifyOrderCreated → order_created', () async {
      await NotifyOrderCreated(repository)(order);

      verify(
        () => repository.create(
          const NotificationDraft(
            userId: 7,
            kind: NotificationKind.orderCreated,
            orderId: '12',
          ),
        ),
      ).called(1);
    });

    test('NotifyPaymentSucceeded → payment_succeeded', () async {
      await NotifyPaymentSucceeded(repository)(order);

      verify(
        () => repository.create(
          const NotificationDraft(
            userId: 7,
            kind: NotificationKind.paymentSucceeded,
            orderId: '12',
          ),
        ),
      ).called(1);
    });
  });
}
