import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:evrika_shop/features/orders/domain/usecases/fetch_order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/fetch_orders.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_cached_orders.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart';
import 'package:evrika_shop/features/orders/domain/usecases/watch_orders_changes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OrderRepository {}

final _time = DateTime(2026, 12, 13, 14, 5);

final _order = Order(
  id: '12',
  userId: 1,
  createdAt: DateTime(2026, 12, 12),
  status: OrderStatus.awaitingPayment,
  paymentMethod: PaymentMethod.qr,
  paymentStatus: PaymentStatus.pending,
  deliveryType: DeliveryType.pickup,
  storeId: 1,
  total: 100,
);

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('GetOrder отдаёт заказ из репозитория', () async {
    when(() => repository.getOrder('12'))
        .thenAnswer((_) async => Success(_order));

    final result = await GetOrder(repository)('12');

    expect((result as Success<Order>).value, _order);
  });

  test('GetCachedOrders: кэш пользователя или null', () async {
    when(() => repository.getCachedOrders(1))
        .thenAnswer((_) async => Success(Cached([_order], _time)));
    when(() => repository.getCachedOrders(2))
        .thenAnswer((_) async => const Success(null));

    final cached = await GetCachedOrders(repository)(1);
    final empty = await GetCachedOrders(repository)(2);

    final value = (cached as Success<Cached<List<Order>>?>).value;
    expect(value?.data, [_order]);
    expect(value?.updatedAt, _time);
    expect((empty as Success<Cached<List<Order>>?>).value, isNull);
  });

  test('FetchOrders: успех и ошибка сети пробрасываются как есть', () async {
    when(() => repository.fetchOrders(1))
        .thenAnswer((_) async => Success(Cached([_order], _time)));
    when(() => repository.fetchOrders(2))
        .thenAnswer((_) async => const Err(NetworkFailure()));

    final ok = await FetchOrders(repository)(1);
    final offline = await FetchOrders(repository)(2);

    expect((ok as Success<Cached<List<Order>>>).value.data, [_order]);
    expect(
      (offline as Err<Cached<List<Order>>>).failure,
      isA<NetworkFailure>(),
    );
  });

  test('GetCachedOrder и FetchOrder — по id', () async {
    when(() => repository.getCachedOrder('12'))
        .thenAnswer((_) async => Success(Cached(_order, _time)));
    when(() => repository.fetchOrder('12'))
        .thenAnswer((_) async => Success(Cached(_order, _time)));

    final cached = await GetCachedOrder(repository)('12');
    final fresh = await FetchOrder(repository)('12');

    expect((cached as Success<Cached<Order>?>).value?.data, _order);
    expect((fresh as Success<Cached<Order>>).value.data, _order);
    verify(() => repository.fetchOrder('12')).called(1);
  });

  test('WatchOrdersChanges — поток репозитория', () async {
    final controller = StreamController<void>.broadcast();
    when(repository.watchChanges).thenAnswer((_) => controller.stream);

    final next = expectLater(WatchOrdersChanges(repository)(), emits(null));
    controller.add(null);

    await next;
    await controller.close();
  });
}
