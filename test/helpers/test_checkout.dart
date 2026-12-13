import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/checkout/domain/entities/checkout_config.dart';
import 'package:evrika_shop/features/checkout/domain/entities/store.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/checkout_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_options.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/place_order.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/checkout_cubit.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_order_created.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

import 'test_catalog.dart';
import 'test_notifications.dart';

class MockCheckoutRepository extends Mock implements CheckoutRepository {}

class MockOrderRepository extends Mock implements OrderRepository {}

const testStores = [
  Store(
    id: 1,
    city: 'Алматы',
    address: 'пр. Абая, 44',
    workHours: '10:00–21:00',
  ),
  Store(
    id: 3,
    city: 'Астана',
    address: 'пр. Туран, 37',
    workHours: '10:00–22:00',
  ),
];

CheckoutConfig mockConfig({bool cashOnDelivery = false}) =>
    CheckoutConfig(cashOnDeliveryEnabled: cashOnDelivery);

/// Мок-репозиторий оформления: [online] = false — «нет сети».
MockCheckoutRepository mockCheckoutRepository({
  bool online = true,
  bool cashOnDelivery = false,
  List<Store> stores = testStores,
}) {
  final repository = MockCheckoutRepository();
  when(repository.fetchConfig).thenAnswer(
    (_) async => online
        ? Success(CheckoutConfig(cashOnDeliveryEnabled: cashOnDelivery))
        : const Err(NetworkFailure()),
  );
  when(repository.fetchStores).thenAnswer(
    (_) async => online ? Success(stores) : const Err(NetworkFailure()),
  );
  return repository;
}

/// Регистрирует в get_it [CheckoutCubit] для тестов всего приложения:
/// роутер создаёт его при открытии `/checkout`.
void registerTestCheckout() {
  final getIt = GetIt.instance;
  if (getIt.isRegistered<CheckoutCubit>()) getIt.unregister<CheckoutCubit>();
  final checkout = mockCheckoutRepository();
  final orders = MockOrderRepository();
  getIt.registerFactory<CheckoutCubit>(
    () => CheckoutCubit(
      GetCheckoutOptions(checkout),
      PlaceOrder(orders),
      NotifyOrderCreated(notificationsSink()),
      testWatchNetworkStatus(),
    ),
  );
}
