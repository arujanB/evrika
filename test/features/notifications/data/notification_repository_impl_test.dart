import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/content/content_record_dto.dart';
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/notifications/data/notifications_changes.dart';
import 'package:evrika_shop/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:evrika_shop/features/notifications/domain/entities/app_notification.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_draft.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_kind.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements ContentRemoteDataSource {}

class _MockClock extends Mock implements Clock {}

final _now = DateTime.utc(2026, 12, 13, 10);

ContentRecordDto _record(
  String id, {
  String type = 'notification',
  String key = '1',
  String createdAt = '2026-12-12T09:00:00Z',
  Map<String, dynamic> data = const {'kind': 'promo', 'isRead': false},
}) => ContentRecordDto(
  id: id,
  type: type,
  key: key,
  createdAt: createdAt,
  data: data,
);

void main() {
  late _MockRemote remote;
  late NotificationsChanges changes;
  late NotificationRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(
      const ContentRecordRequestDto(type: '', key: '', createdAt: '', data: {}),
    );
    registerFallbackValue(const ContentDataUpdateDto(data: {}));
  });

  setUp(() {
    remote = _MockRemote();
    changes = NotificationsChanges();
    final clock = _MockClock();
    when(clock.now).thenReturn(_now);
    repository = NotificationRepositoryImpl(remote, changes, clock);
  });

  tearDown(() => changes.dispose());

  void server(List<ContentRecordDto> records) => when(
    () => remote.getContent(
      type: 'notification',
      key: '1',
      sortBy: 'createdAt',
      order: 'desc',
    ),
  ).thenAnswer((_) async => records);

  group('fetchNotifications', () {
    test('точное совпадение type и key, незнакомый kind пропускаем, новые '
        'сверху', () async {
      server([
        _record('1', createdAt: '2026-12-10T09:00:00Z'),
        _record('2', key: '10'), // подстрока «1»
        _record('3', type: 'notification_old'),
        _record('4', data: {'kind': 'birthday'}),
        _record(
          '5',
          createdAt: '2026-12-12T10:00:00Z',
          data: {
            'kind': 'shipment_status',
            'orderId': 12, // числом — тоже читаем
            'shipmentId': '1',
            'status': 'out_for_delivery',
            'isRead': true,
          },
        ),
      ]);

      final result = await repository.fetchNotifications(1);

      final List<AppNotification> list = (result as Success).value;
      expect(list.map((n) => n.id), ['5', '1']);
      expect(
        list.first,
        AppNotification(
          id: '5',
          userId: 1,
          kind: NotificationKind.shipmentStatus,
          createdAt: DateTime.utc(2026, 12, 12, 10).toLocal(),
          isRead: true,
          orderId: '12',
          shipmentId: '1',
          status: ShipmentStatus.outForDelivery,
        ),
      );
    });

    test('404 → пустой список', () async {
      when(
        () => remote.getContent(
          type: 'notification',
          key: '1',
          sortBy: 'createdAt',
          order: 'desc',
        ),
      ).thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchNotifications(1);

      expect((result as Success).value, isEmpty);
    });

    test('нет сети → NetworkFailure', () async {
      when(
        () => remote.getContent(
          type: 'notification',
          key: '1',
          sortBy: 'createdAt',
          order: 'desc',
        ),
      ).thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchNotifications(1);

      expect((result as Err).failure, isA<NetworkFailure>());
    });
  });

  group('markAsRead', () {
    final notification = AppNotification(
      id: '7',
      userId: 1,
      kind: NotificationKind.promo,
      createdAt: DateTime(2026, 12, 12),
      link: '/catalog/tv',
    );

    test('PUT /content/:id с полным data и isRead: true', () async {
      when(() => remote.updateContent(any(), any()))
          .thenAnswer((_) async => _record('7'));

      final result = await repository.markAsRead(notification);

      expect((result as Success).value, notification.copyWith(isRead: true));
      final captured = verify(() => remote.updateContent('7', captureAny()))
          .captured;
      expect((captured.single as ContentDataUpdateDto).data, {
        'kind': 'promo',
        'link': '/catalog/tv',
        'orderId': null,
        'shipmentId': null,
        'status': null,
        'isRead': true,
      });
    });

    test('нет сети → NetworkFailure', () async {
      when(() => remote.updateContent(any(), any()))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.markAsRead(notification);

      expect((result as Err).failure, isA<NetworkFailure>());
    });
  });

  group('create', () {
    const draft = NotificationDraft(
      userId: 1,
      kind: NotificationKind.orderCreated,
      orderId: '12',
    );

    test('POST /content: key = userId, время сейчас; сообщает об '
        'изменении', () async {
      when(() => remote.createContent(any())).thenAnswer(
        (_) async => _record(
          '42',
          createdAt: _now.toIso8601String(),
          data: {'kind': 'order_created', 'orderId': '12', 'isRead': false},
        ),
      );
      var notified = 0;
      final sub = repository.watchChanges().listen((_) => notified++);

      final result = await repository.create(draft);
      await pumpEventQueue();
      await sub.cancel();

      expect((result as Success).value.id, '42');
      final body =
          verify(() => remote.createContent(captureAny())).captured.single
              as ContentRecordRequestDto;
      expect(body.type, 'notification');
      expect(body.key, '1');
      expect(body.createdAt, '2026-12-13T10:00:00.000Z');
      expect(body.data['kind'], 'order_created');
      expect(body.data['orderId'], '12');
      expect(body.data['isRead'], false);
      expect(notified, 1);
    });

    test('ошибка → Err, об изменении не сообщает', () async {
      when(() => remote.createContent(any()))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 500));
      var notified = 0;
      final sub = repository.watchChanges().listen((_) => notified++);

      final result = await repository.create(draft);
      await pumpEventQueue();
      await sub.cancel();

      expect((result as Err).failure, isA<ServerFailure>());
      expect(notified, 0);
    });
  });
}
