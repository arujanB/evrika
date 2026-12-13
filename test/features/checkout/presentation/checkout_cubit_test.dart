import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_options.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/place_order.dart';
import 'package:evrika_shop/features/checkout/domain/validation/order_draft_validator.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/checkout_cubit.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_draft.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_kind.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_order_created.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_draft.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_checkout.dart';
import '../../../helpers/test_notifications.dart';

const _item = CartItem(
  productId: 1,
  title: 'A',
  price: 100,
  stock: 5,
  dcId: 'dc-almaty',
  quantity: 1,
);

final _order = Order(
  id: '12',
  userId: 1,
  createdAt: DateTime(2026, 12, 12),
  status: OrderStatus.awaitingPayment,
  paymentMethod: PaymentMethod.card,
  paymentStatus: PaymentStatus.pending,
  deliveryType: DeliveryType.pickup,
  storeId: 1,
  total: 100,
);

void main() {
  late MockOrderRepository orders;
  late MockNotificationRepository notifications;

  setUpAll(() {
    registerFallbackValue(
      const OrderDraft(
        userId: 0,
        deliveryType: DeliveryType.pickup,
        paymentMethod: PaymentMethod.card,
        items: [],
      ),
    );
  });

  setUp(() {
    orders = MockOrderRepository();
    notifications = notificationsSink();
    when(() => orders.createOrder(any()))
        .thenAnswer((_) async => Success(_order));
  });

  CheckoutCubit build({
    bool online = true,
    bool cash = false,
    Stream<bool> network = const Stream.empty(),
  }) {
    final cubit = CheckoutCubit(
      GetCheckoutOptions(
        mockCheckoutRepository(online: online, cashOnDelivery: cash),
      ),
      PlaceOrder(orders),
      NotifyOrderCreated(notifications),
      testWatchNetworkStatus(network),
    );
    addTearDown(cubit.close);
    return cubit;
  }

  Future<void> place(CheckoutCubit cubit, {String address = ''}) =>
      cubit.placeOrder(userId: 1, items: const [_item], address: address);

  test('load: магазины и конфиг', () async {
    final cubit = build(cash: true);

    await cubit.load();

    expect(cubit.state.options?.stores, testStores);
    expect(cubit.state.cashOnDeliveryEnabled, isTrue);
  });

  test('без сети → loadFailure; сеть появилась → загрузились сами', () async {
    final network = StreamController<bool>();
    addTearDown(network.close);
    var online = false;
    final repository = MockCheckoutRepository();
    when(repository.fetchConfig).thenAnswer(
      (_) async => online ? Success(mockConfig()) : const Err(NetworkFailure()),
    );
    when(repository.fetchStores).thenAnswer(
      (_) async =>
          online ? const Success(testStores) : const Err(NetworkFailure()),
    );
    final cubit = CheckoutCubit(
      GetCheckoutOptions(repository),
      PlaceOrder(orders),
      NotifyOrderCreated(notifications),
      testWatchNetworkStatus(network.stream),
    );
    addTearDown(cubit.close);

    await cubit.load();
    expect(cubit.state.loadFailure, isA<NetworkFailure>());
    expect(cubit.state.options, isNull);

    online = true;
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.options?.stores, testStores);
    expect(cubit.state.loadFailure, isNull);
  });

  test('самовывоз без магазина → ошибка, заказ не создаётся', () async {
    final cubit = build();
    await cubit.load();

    await place(cubit);

    expect(cubit.state.draftError, OrderDraftError.storeRequired);
    verifyNever(() => orders.createOrder(any()));
  });

  test('доставка без адреса → ошибка адреса', () async {
    final cubit = build();
    await cubit.load();
    cubit.selectDeliveryType(DeliveryType.delivery);

    await place(cubit, address: ' ');

    expect(cubit.state.draftError, OrderDraftError.addressRequired);
  });

  test('выбор исправляет ошибку', () async {
    final cubit = build();
    await cubit.load();
    await place(cubit);

    cubit.selectStore(1);

    expect(cubit.state.draftError, isNull);
  });

  test('успех → placedOrder, в черновике всё выбранное', () async {
    final cubit = build();
    await cubit.load();
    cubit
      ..selectStore(3)
      ..selectPaymentMethod(PaymentMethod.qr);

    await place(cubit);

    expect(cubit.state.placedOrder, _order);
    final draft =
        verify(() => orders.createOrder(captureAny())).captured.single
            as OrderDraft;
    expect(draft.storeId, 3);
    expect(draft.storeAddress, 'Астана, пр. Туран, 37');
    expect(draft.paymentMethod, PaymentMethod.qr);
    expect(draft.userId, 1);
  });

  test('успех → одно уведомление order_created владельцу заказа', () async {
    final cubit = build();
    await cubit.load();
    cubit.selectStore(1);

    await place(cubit);
    await pumpEventQueue();

    verify(
      () => notifications.create(
        const NotificationDraft(
          userId: 1,
          kind: NotificationKind.orderCreated,
          orderId: '12',
        ),
      ),
    ).called(1);
  });

  test('уведомление не создалось → заказ всё равно оформлен', () async {
    when(() => notifications.create(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    final cubit = build();
    await cubit.load();
    cubit.selectStore(1);

    await place(cubit);
    await pumpEventQueue();

    expect(cubit.state.placedOrder, _order);
    expect(cubit.state.submitFailure, isNull);
  });

  test('двойное нажатие → один заказ', () async {
    final completer = Completer<Result<Order>>();
    when(() => orders.createOrder(any())).thenAnswer((_) => completer.future);
    final cubit = build();
    await cubit.load();
    cubit.selectStore(1);

    final first = place(cubit);
    final second = place(cubit);
    expect(cubit.state.isSubmitting, isTrue);
    completer.complete(Success(_order));
    await Future.wait([first, second]);

    verify(() => orders.createOrder(any())).called(1);
    expect(cubit.state.isSubmitting, isFalse);
  });

  test('сеть пропала при создании → submitFailure, можно повторить', () async {
    when(() => orders.createOrder(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    final cubit = build();
    await cubit.load();
    cubit.selectStore(1);

    await place(cubit);

    expect(cubit.state.submitFailure, isA<NetworkFailure>());
    expect(cubit.state.isSubmitting, isFalse);
    expect(cubit.state.placedOrder, isNull);
    verifyNever(() => notifications.create(any()));
  });

  test('наличные выключены в конфиге → нельзя оформить', () async {
    final cubit = build();
    await cubit.load();
    cubit
      ..selectStore(1)
      ..selectPaymentMethod(PaymentMethod.cash);

    await place(cubit);

    expect(cubit.state.draftError, OrderDraftError.cashUnavailable);
  });
}
