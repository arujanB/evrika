import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:evrika_shop/features/cart/domain/usecases/clear_cart.dart';
import 'package:evrika_shop/features/checkout/domain/entities/checkout_config.dart';
import 'package:evrika_shop/features/checkout/domain/entities/checkout_options.dart';
import 'package:evrika_shop/features/checkout/domain/entities/store.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/checkout_repository.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_options.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/pay_by_card.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/place_order.dart';
import 'package:evrika_shop/features/checkout/domain/validation/order_draft_validator.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_draft.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheckoutRepository extends Mock implements CheckoutRepository {}

class _MockOrderRepository extends Mock implements OrderRepository {}

class _MockCartRepository extends Mock implements CartRepository {}

class _MockPaymentRepository extends Mock implements PaymentRepository {}

const _item = CartItem(
  productId: 1,
  title: 'A',
  price: 100,
  stock: 5,
  dcId: 'dc-almaty',
  quantity: 1,
);

const _store = Store(id: 1, city: 'Алматы', address: 'пр. Абая, 44');

const _pickup = OrderDraft(
  userId: 1,
  deliveryType: DeliveryType.pickup,
  storeId: 1,
  paymentMethod: PaymentMethod.card,
  items: [_item],
);

void main() {
  setUpAll(() {
    registerFallbackValue(_pickup);
    registerFallbackValue(const Cart());
  });

  group('GetCheckoutOptions', () {
    late _MockCheckoutRepository repository;

    setUp(() => repository = _MockCheckoutRepository());

    test('конфиг + магазины', () async {
      when(repository.fetchConfig).thenAnswer(
        (_) async => const Success(CheckoutConfig(cashOnDeliveryEnabled: true)),
      );
      when(repository.fetchStores)
          .thenAnswer((_) async => const Success([_store]));

      final result = await GetCheckoutOptions(repository)();

      expect(
        (result as Success<CheckoutOptions>).value,
        const CheckoutOptions(
          config: CheckoutConfig(cashOnDeliveryEnabled: true),
          stores: [_store],
        ),
      );
    });

    test('любой запрос упал → Failure', () async {
      when(repository.fetchConfig)
          .thenAnswer((_) async => const Success(CheckoutConfig()));
      when(repository.fetchStores)
          .thenAnswer((_) async => const Err(NetworkFailure()));

      final result = await GetCheckoutOptions(repository)();

      expect((result as Err<CheckoutOptions>).failure, isA<NetworkFailure>());
    });
  });

  test('PlaceOrder обрезает пробелы в адресе и создаёт заказ', () async {
    final repository = _MockOrderRepository();
    final order = Order(
      id: '12',
      userId: 1,
      createdAt: DateTime(2026, 12, 12),
      status: OrderStatus.awaitingPayment,
      paymentMethod: PaymentMethod.card,
      paymentStatus: PaymentStatus.pending,
      deliveryType: DeliveryType.delivery,
      total: 100,
    );
    when(() => repository.createOrder(any()))
        .thenAnswer((_) async => Success(order));

    final result = await PlaceOrder(repository)(
      _pickup.copyWith(
        deliveryType: DeliveryType.delivery,
        address: '  ул. Абая, 1  ',
      ),
    );

    expect((result as Success<Order>).value, order);
    final sent =
        verify(() => repository.createOrder(captureAny())).captured.single
            as OrderDraft;
    expect(sent.address, 'ул. Абая, 1');
  });

  group('ClearCart', () {
    test('сохраняет пустую корзину', () async {
      final repository = _MockCartRepository();
      when(() => repository.saveCart(any()))
          .thenAnswer((_) async => const Success(null));

      final result = await ClearCart(repository)();

      expect((result as Success<Cart>).value.isEmpty, isTrue);
      verify(() => repository.saveCart(const Cart()));
    });

    test('ошибка записи → Failure', () async {
      final repository = _MockCartRepository();
      when(() => repository.saveCart(any()))
          .thenAnswer((_) async => const Err(CacheFailure()));

      final result = await ClearCart(repository)();

      expect((result as Err<Cart>).failure, isA<CacheFailure>());
    });
  });

  group('OrderDraftValidator', () {
    OrderDraftError? check(OrderDraft d, {bool cash = false}) =>
        OrderDraftValidator.validate(d, cashOnDeliveryEnabled: cash);

    test('самовывоз с магазином — ок', () => expect(check(_pickup), isNull));

    test('пустая корзина', () {
      expect(check(_pickup.copyWith(items: [])), OrderDraftError.emptyCart);
    });

    test('самовывоз без магазина', () {
      expect(
        check(_pickup.copyWith(storeId: null)),
        OrderDraftError.storeRequired,
      );
    });

    test('доставка: адрес обязателен и не короче 5 символов', () {
      final delivery = _pickup.copyWith(deliveryType: DeliveryType.delivery);
      expect(check(delivery), OrderDraftError.addressRequired);
      expect(
        check(delivery.copyWith(address: '  ул  ')),
        OrderDraftError.addressRequired,
      );
      expect(check(delivery.copyWith(address: 'ул. Абая, 1')), isNull);
    });

    test('наличные только при флаге конфига', () {
      final cash = _pickup.copyWith(paymentMethod: PaymentMethod.cash);
      expect(check(cash), OrderDraftError.cashUnavailable);
      expect(check(cash, cash: true), isNull);
    });
  });

  test('PayByCard отправляет номер без пробелов маски', () async {
    final repository = _MockPaymentRepository();
    when(() => repository.payByCard('12', '4000000000000002'))
        .thenAnswer((_) async => const Success(PaymentStatus.failed));

    final result = await PayByCard(repository)('12', '4000 0000 0000 0002');

    expect((result as Success<PaymentStatus>).value, PaymentStatus.failed);
  });
}
