import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/pay_by_card.dart';
import 'package:evrika_shop/features/checkout/domain/validation/card_validator.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/card_payment_cubit.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_draft.dart';
import 'package:evrika_shop/features/notifications/domain/entities/notification_kind.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_payment_succeeded.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_notifications.dart';

class _MockOrders extends Mock implements OrderRepository {}

class _MockPayments extends Mock implements PaymentRepository {}

class _MockClock extends Mock implements Clock {}

final _order = Order(
  id: '12',
  userId: 1,
  createdAt: DateTime(2026, 12, 12),
  status: OrderStatus.awaitingPayment,
  paymentMethod: PaymentMethod.card,
  paymentStatus: PaymentStatus.pending,
  deliveryType: DeliveryType.pickup,
  storeId: 1,
  total: 699980,
);

void main() {
  late _MockOrders orders;
  late _MockPayments payments;
  late MockNotificationRepository notifications;
  late CardPaymentCubit cubit;

  setUp(() async {
    orders = _MockOrders();
    payments = _MockPayments();
    final clock = _MockClock();
    when(clock.now).thenReturn(DateTime(2026, 12, 13));
    when(() => orders.getOrder('12')).thenAnswer((_) async => Success(_order));
    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) async => const Success(PaymentStatus.paid));
    notifications = notificationsSink();
    cubit = CardPaymentCubit(
      GetOrder(orders),
      PayByCard(payments),
      NotifyPaymentSucceeded(notifications),
      clock,
    );
    addTearDown(cubit.close);
    await cubit.load('12');
  });

  Future<void> pay({
    String number = '4242 4242 4242 4242',
    String expiry = '12/28',
    String cvv = '123',
  }) => cubit.pay(number: number, expiry: expiry, cvv: cvv);

  test('load: заказ для суммы', () {
    expect(cubit.state.order, _order);
    expect(cubit.state.paid, isFalse);
  });

  test('уже оплаченный заказ → сразу paid', () async {
    when(() => orders.getOrder('12')).thenAnswer(
      (_) async => Success(_order.copyWith(paymentStatus: PaymentStatus.paid)),
    );

    await cubit.load('12');

    expect(cubit.state.paid, isTrue);
  });

  test('ошибки полей → оплата не начинается', () async {
    await pay(number: '4242 4242 4242 4241', expiry: '11/26', cvv: '1');

    expect(cubit.state.numberError, CardFieldError.invalidNumber);
    expect(cubit.state.expiryError, CardFieldError.expired);
    expect(cubit.state.cvvError, CardFieldError.invalidCvv);
    verifyNever(() => payments.payByCard(any(), any()));
  });

  test('верная карта → номер без пробелов, paid', () async {
    await pay();

    verify(() => payments.payByCard('12', '4242424242424242')).called(1);
    expect(cubit.state.paid, isTrue);
    expect(cubit.state.isPaying, isFalse);
  });

  test('отказ банка → declined, можно платить снова', () async {
    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) async => const Success(PaymentStatus.failed));

    await pay(number: '4000 0000 0000 0002');

    expect(cubit.state.declined, isTrue);
    expect(cubit.state.paid, isFalse);

    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) async => const Success(PaymentStatus.paid));
    await pay();

    expect(cubit.state.declined, isFalse);
    expect(cubit.state.paid, isTrue);
  });

  test('двойное нажатие «Оплатить» → один платёж', () async {
    final completer = Completer<Result<PaymentStatus>>();
    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) => completer.future);

    final first = pay();
    final second = pay();
    expect(cubit.state.isPaying, isTrue);
    completer.complete(const Success(PaymentStatus.paid));
    await Future.wait([first, second]);

    verify(() => payments.payByCard(any(), any())).called(1);
  });

  test('после успеха повторное нажатие ничего не делает', () async {
    await pay();
    await pay();

    verify(() => payments.payByCard(any(), any())).called(1);
  });

  test('нет сети при оплате → payFailure, не paid', () async {
    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));

    await pay();

    expect(cubit.state.payFailure, isA<NetworkFailure>());
    expect(cubit.state.paid, isFalse);
    expect(cubit.state.isPaying, isFalse);
  });

  group('уведомление payment_succeeded', () {
    test('оплачено → ровно одно, даже после повторного нажатия', () async {
      await pay();
      await pay();
      await pumpEventQueue();

      verify(
        () => notifications.create(
          const NotificationDraft(
            userId: 1,
            kind: NotificationKind.paymentSucceeded,
            orderId: '12',
          ),
        ),
      ).called(1);
    });

    test('отказ банка → нет', () async {
      when(() => payments.payByCard(any(), any()))
          .thenAnswer((_) async => const Success(PaymentStatus.failed));

      await pay(number: '4000 0000 0000 0002');
      await pumpEventQueue();

      verifyNever(() => notifications.create(any()));
    });

    test('открыли экран уже оплаченного заказа → нет', () async {
      when(() => orders.getOrder('12')).thenAnswer(
        (_) async =>
            Success(_order.copyWith(paymentStatus: PaymentStatus.paid)),
      );

      await cubit.load('12');
      await pumpEventQueue();

      verifyNever(() => notifications.create(any()));
    });
  });
}
