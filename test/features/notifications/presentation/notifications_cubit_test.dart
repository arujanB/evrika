import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/notifications/domain/entities/app_notification.dart';
import 'package:evrika_shop/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_notifications.dart';

final _a = testNotification(id: 'a');
final _b = testNotification(id: 'b');
final _read = testNotification(id: 'c', isRead: true);

void main() {
  late MockNotificationRepository repository;
  late StreamController<bool> network;
  late StreamController<void> changes;
  late NotificationsCubit cubit;

  setUpAll(() => registerFallbackValue(_a));

  setUp(() {
    repository = MockNotificationRepository();
    network = StreamController<bool>.broadcast();
    changes = StreamController<void>.broadcast();
    when(repository.watchChanges).thenAnswer((_) => changes.stream);
    cubit = buildTestNotificationsCubitWith(
      repository,
      watchNetworkStatus: testWatchNetworkStatus(network.stream),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
    await changes.close();
  });

  void server(int userId, Result<List<AppNotification>> result) =>
      when(() => repository.fetchNotifications(userId))
          .thenAnswer((_) async => result);

  test('load: список и счётчик непрочитанных', () async {
    server(1, Success([_a, _b, _read]));

    await cubit.load(1);

    expect(cubit.state.userId, 1);
    expect(cubit.state.items, [_a, _b, _read]);
    expect(cubit.state.unreadCount, 2);
    expect(cubit.state.isLoading, isFalse);
  });

  test('гость (userId нет) — refresh ничего не запрашивает', () async {
    await cubit.refresh();

    verifyNever(() => repository.fetchNotifications(any()));
    expect(cubit.state.unreadCount, 0);
  });

  test('сменился пользователь — чужие уведомления сразу исчезают', () async {
    server(1, Success([_a]));
    await cubit.load(1);
    final completer = Completer<Result<List<AppNotification>>>();
    when(() => repository.fetchNotifications(2))
        .thenAnswer((_) => completer.future);

    final loading = cubit.load(2);
    expect(cubit.state.items, isEmpty);
    expect(cubit.state.userId, 2);

    completer.complete(Success([_b]));
    await loading;
    expect(cubit.state.items, [_b]);
  });

  test('ответ для вышедшего пользователя игнорируется', () async {
    final completer = Completer<Result<List<AppNotification>>>();
    when(() => repository.fetchNotifications(1))
        .thenAnswer((_) => completer.future);

    final loading = cubit.load(1);
    cubit.reset();
    completer.complete(Success([_a]));
    await loading;

    expect(cubit.state.userId, isNull);
    expect(cubit.state.items, isEmpty);
  });

  test('нет сети и данных → ошибка; сеть появилась → загрузились', () async {
    server(1, const Err(NetworkFailure()));
    await cubit.load(1);
    expect(cubit.state.failure, isA<NetworkFailure>());
    expect(cubit.state.isOffline, isTrue);

    server(1, Success([_a]));
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.items, [_a]);
    expect(cubit.state.failure, isNull);
    expect(cubit.state.isOffline, isFalse);
  });

  test('создано новое уведомление → перечитывает сам', () async {
    server(1, Success([_a]));
    await cubit.load(1);

    server(1, Success([_b, _a]));
    changes.add(null);
    await pumpEventQueue();

    expect(cubit.state.items, [_b, _a]);
    expect(cubit.state.unreadCount, 2);
  });

  group('open', () {
    test('сразу прочитано, счётчик падает до ответа сервера', () async {
      server(1, Success([_a, _b]));
      await cubit.load(1);
      final completer = Completer<Result<AppNotification>>();
      when(() => repository.markAsRead(_a)).thenAnswer((_) => completer.future);

      final opening = cubit.open(_a);
      expect(cubit.state.unreadCount, 1);

      completer.complete(Success(_a.copyWith(isRead: true)));
      expect(await opening, isTrue);
      expect(cubit.state.items.first.isRead, isTrue);
      expect(cubit.state.unreadCount, 1);
    });

    test('PUT не прошёл → снова непрочитано и false', () async {
      server(1, Success([_a]));
      await cubit.load(1);
      when(() => repository.markAsRead(_a))
          .thenAnswer((_) async => const Err(NetworkFailure()));

      final ok = await cubit.open(_a);

      expect(ok, isFalse);
      expect(cubit.state.items.single.isRead, isFalse);
      expect(cubit.state.unreadCount, 1);
    });

    test('уже прочитанное — без запроса', () async {
      server(1, Success([_read]));
      await cubit.load(1);

      expect(await cubit.open(_read), isTrue);
      verifyNever(() => repository.markAsRead(any()));
    });
  });
}
