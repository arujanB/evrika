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
import 'package:evrika_shop/features/orders/domain/usecases/watch_orders_changes.dart';
import 'package:evrika_shop/features/orders/presentation/cubit/order_details_cubit.dart';
import 'package:evrika_shop/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

import 'test_catalog.dart';

class MockOrderRepo extends Mock implements OrderRepository {}

/// Заказ для тестов экранов: [statuses] — текущие статусы отправлений.
Order testOrder({
  String id = '12',
  PaymentStatus paymentStatus = PaymentStatus.paid,
  PaymentMethod paymentMethod = PaymentMethod.card,
  OrderStatus status = OrderStatus.processing,
  List<ShipmentStatus> statuses = const [ShipmentStatus.accepted],
}) => Order(
  id: id,
  userId: 1,
  createdAt: DateTime(2026, 12, 13, 14, 5),
  status: status,
  paymentMethod: paymentMethod,
  paymentStatus: paymentStatus,
  deliveryType: DeliveryType.pickup,
  storeId: 1,
  storeAddress: 'Алматы, пр. Абая, 44',
  total: 649990,
  shipments: [
    for (final (int i, ShipmentStatus s) in statuses.indexed)
      Shipment(
        id: '${i + 1}',
        dcId: 'dc-almaty',
        status: s,
        items: const [
          OrderItem(
            productId: 1,
            title: 'LG OLED55C4',
            price: 649990,
            quantity: 1,
          ),
        ],
      ),
  ],
);

/// Регистрирует в get_it [OrdersCubit] и [OrderDetailsCubit] для тестов
/// всего приложения: у любого пользователя заказы [orders], кэша нет.
MockOrderRepo registerTestOrders({List<Order> orders = const []}) {
  final DateTime updatedAt = DateTime(2026, 12, 13);
  final repository = MockOrderRepo();
  when(() => repository.getCachedOrders(any()))
      .thenAnswer((_) async => const Success(null));
  when(() => repository.fetchOrders(any()))
      .thenAnswer((_) async => Success(Cached(orders, updatedAt)));
  when(() => repository.getCachedOrder(any()))
      .thenAnswer((_) async => const Success(null));
  when(() => repository.fetchOrder(any())).thenAnswer((inv) async {
    final String id = inv.positionalArguments.single as String;
    for (final Order o in orders) {
      if (o.id == id) return Success(Cached(o, updatedAt));
    }
    return const Err(ServerFailure(statusCode: 404));
  });
  when(repository.watchChanges).thenAnswer((_) => const Stream.empty());

  final getIt = GetIt.instance;
  if (getIt.isRegistered<OrdersCubit>()) getIt.unregister<OrdersCubit>();
  if (getIt.isRegistered<OrderDetailsCubit>()) {
    getIt.unregister<OrderDetailsCubit>();
  }
  getIt.registerFactory<OrderDetailsCubit>(
    () => OrderDetailsCubit(
      GetCachedOrder(repository),
      FetchOrder(repository),
      testWatchNetworkStatus(),
      WatchOrdersChanges(repository),
    ),
  );
  getIt.registerFactory<OrdersCubit>(
    () => OrdersCubit(
      GetCachedOrders(repository),
      FetchOrders(repository),
      testWatchNetworkStatus(),
      WatchOrdersChanges(repository),
    ),
  );
  return repository;
}
