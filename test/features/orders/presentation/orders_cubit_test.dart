import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/fetch_orders.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_orders.dart';
import 'package:evrika_shop/features/orders/domain/usecases/watch_orders_changes.dart';
import 'package:evrika_shop/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_orders.dart';

final _old = DateTime(2026, 12, 10);
final _fresh = DateTime(2026, 12, 13);
final _a = testOrder(id: '1');
final _b = testOrder(id: '2');

void main() {
  late MockOrderRepo repository;
  late StreamController<bool> network;
  late StreamController<void> changes;
  late OrdersCubit cubit;

  setUp(() {
    repository = MockOrderRepo();
    network = StreamController<bool>.broadcast();
    changes = StreamController<void>.broadcast();
    when(repository.watchChanges).thenAnswer((_) => changes.stream);
    cubit = OrdersCubit(
      GetCachedOrders(repository),
      FetchOrders(repository),
      testWatchNetworkStatus(network.stream),
      WatchOrdersChanges(repository),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
    await changes.close();
  });

  void cache(int userId, List<Order>? orders) =>
      when(() => repository.getCachedOrders(userId)).thenAnswer(
        (_) async => Success(orders == null ? null : Cached(orders, _old)),
      );

  void server(int userId, Result<Cached<List<Order>>> result) =>
      when(() => repository.fetchOrders(userId))
          .thenAnswer((_) async => result);

  test('сначала кэш, потом свежие данные', () async {
    cache(1, [_a]);
    server(1, Success(Cached([_b, _a], _fresh)));
    final seen = <List<Order>>[];
    final sub = cubit.stream.listen((s) => seen.add(s.orders));

    await cubit.load(1);
    await sub.cancel();

    expect(seen, anyElement(equals([_a])));
    expect(cubit.state.orders, [_b, _a]);
    expect(cubit.state.isLoading, isFalse);
    expect(cubit.state.isOffline, isFalse);
    expect(cubit.state.updatedAt, _fresh);
  });

  test('нет сети, есть кэш → кэш + офлайн, без ошибки', () async {
    cache(1, [_a]);
    server(1, const Err(NetworkFailure()));

    await cubit.load(1);

    expect(cubit.state.orders, [_a]);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.updatedAt, _old);
    expect(cubit.state.failure, isNull);
  });

  test('нет сети и кэша → ошибка; «Повторить» загружает снова', () async {
    cache(1, null);
    server(1, const Err(NetworkFailure()));

    await cubit.load(1);
    expect(cubit.state.failure, isA<NetworkFailure>());
    expect(cubit.state.isLoaded, isFalse);

    server(1, Success(Cached([_a], _fresh)));
    await cubit.retry();

    expect(cubit.state.orders, [_a]);
    expect(cubit.state.failure, isNull);
  });

  test('сервер: заказов нет → пустой, но загруженный список', () async {
    cache(1, null);
    server(1, Success(Cached(const [], _fresh)));

    await cubit.load(1);

    expect(cubit.state.orders, isEmpty);
    expect(cubit.state.isLoaded, isTrue);
  });

  test(
    'pull-to-refresh: повторный запрос, пока идёт первый, игнорируется',
    () async {
      cache(1, [_a]);
      server(1, Success(Cached([_a], _fresh)));
      await cubit.load(1);
      final completer = Completer<Result<Cached<List<Order>>>>();
      when(() => repository.fetchOrders(1)).thenAnswer((_) => completer.future);

      final first = cubit.refresh();
      final second = cubit.refresh();
      completer.complete(Success(Cached([_b], _fresh)));
      await Future.wait([first, second]);

      verify(() => repository.fetchOrders(1)).called(2); // load + 1 refresh
      expect(cubit.state.orders, [_b]);
    },
  );

  test('сеть появилась после офлайна → обновляемся сами', () async {
    cache(1, [_a]);
    server(1, const Err(NetworkFailure()));
    await cubit.load(1);

    server(1, Success(Cached([_b], _fresh)));
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.orders, [_b]);
    expect(cubit.state.isOffline, isFalse);
  });

  test('заказы изменились (оплата, новый заказ) → обновляемся сами', () async {
    cache(1, null);
    server(1, Success(Cached([_a], _fresh)));
    await cubit.load(1);

    server(1, Success(Cached([_b, _a], _fresh)));
    changes.add(null);
    await pumpEventQueue();

    expect(cubit.state.orders, [_b, _a]);
  });

  test('другой пользователь: чужие заказы сразу пропадают', () async {
    cache(1, [_a]);
    server(1, Success(Cached([_a], _fresh)));
    await cubit.load(1);
    cache(2, null);
    final completer = Completer<Result<Cached<List<Order>>>>();
    when(() => repository.fetchOrders(2)).thenAnswer((_) => completer.future);

    final loading = cubit.load(2);
    await pumpEventQueue();
    expect(cubit.state.orders, isEmpty);
    expect(cubit.state.userId, 2);

    completer.complete(Success(Cached([_b], _fresh)));
    await loading;
    expect(cubit.state.orders, [_b]);
  });

  test('reset — заказы забыты', () async {
    cache(1, [_a]);
    server(1, Success(Cached([_a], _fresh)));
    await cubit.load(1);

    cubit.reset();

    expect(cubit.state.orders, isEmpty);
    expect(cubit.state.userId, isNull);
  });
}
