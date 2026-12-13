import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/usecases/fetch_order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/watch_orders_changes.dart';
import 'package:evrika_shop/features/orders/presentation/cubit/order_details_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_orders.dart';

final _old = DateTime(2026, 12, 10);
final _fresh = DateTime(2026, 12, 13);
final _cached = testOrder();
final _moved = testOrder(statuses: [ShipmentStatus.processed]);

void main() {
  late MockOrderRepo repository;
  late StreamController<bool> network;
  late StreamController<void> changes;
  late OrderDetailsCubit cubit;

  setUp(() {
    repository = MockOrderRepo();
    network = StreamController<bool>.broadcast();
    changes = StreamController<void>.broadcast();
    when(repository.watchChanges).thenAnswer((_) => changes.stream);
    cubit = OrderDetailsCubit(
      GetCachedOrder(repository),
      FetchOrder(repository),
      testWatchNetworkStatus(network.stream),
      WatchOrdersChanges(repository),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
    await changes.close();
  });

  void cache(Order? order) => when(() => repository.getCachedOrder('12'))
      .thenAnswer(
        (_) async => Success(order == null ? null : Cached(order, _old)),
      );

  void server(Result<Cached<Order>> result) =>
      when(() => repository.fetchOrder('12')).thenAnswer((_) async => result);

  test('сначала кэш, потом свежий заказ (с движением логистики)', () async {
    cache(_cached);
    server(Success(Cached(_moved, _fresh)));
    final seen = <Order?>[];
    final sub = cubit.stream.listen((s) => seen.add(s.order));

    await cubit.load('12');
    await sub.cancel();

    expect(seen, contains(_cached));
    expect(cubit.state.order, _moved);
    expect(cubit.state.updatedAt, _fresh);
    expect(cubit.state.isLoading, isFalse);
  });

  test('нет сети, есть кэш → кэш + офлайн-баннер', () async {
    cache(_cached);
    server(const Err(NetworkFailure()));

    await cubit.load('12');

    expect(cubit.state.order, _cached);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.failure, isNull);
    expect(cubit.state.updatedAt, _old);
  });

  test('нет сети и кэша → ошибка, «Повторить» помогает', () async {
    cache(null);
    server(const Err(NetworkFailure()));
    await cubit.load('12');
    expect(cubit.state.failure, isA<NetworkFailure>());

    server(Success(Cached(_moved, _fresh)));
    await cubit.retry();

    expect(cubit.state.order, _moved);
    expect(cubit.state.failure, isNull);
  });

  test('pull-to-refresh приносит следующий статус', () async {
    cache(null);
    server(Success(Cached(_cached, _old)));
    await cubit.load('12');

    server(Success(Cached(_moved, _fresh)));
    await cubit.refresh();

    expect(
      cubit.state.order?.shipments.single.status,
      ShipmentStatus.processed,
    );
  });

  test('сеть появилась / заказ оплатили → обновляемся сами', () async {
    cache(_cached);
    server(const Err(NetworkFailure()));
    await cubit.load('12');

    server(Success(Cached(_moved, _fresh)));
    network.add(true);
    await pumpEventQueue();
    expect(cubit.state.order, _moved);
    expect(cubit.state.isOffline, isFalse);

    final paid = testOrder(statuses: [ShipmentStatus.assembled]);
    server(Success(Cached(paid, _fresh)));
    changes.add(null);
    await pumpEventQueue();
    expect(cubit.state.order, paid);
  });
}
