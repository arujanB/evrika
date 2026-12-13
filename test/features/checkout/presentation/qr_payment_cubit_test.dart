import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/checkout/domain/entities/checkout_config.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/checkout_repository.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/expire_qr_payment.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_config.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/restart_qr_payment.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/simulate_qr_bank_payment.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/qr_payment_cubit.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/qr_payment_state.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_payment_succeeded.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart';
import 'package:evrika_shop/features/checkout/presentation/pages/qr_payment_page.dart';
import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helpers/test_cart.dart';
import '../../../helpers/test_notifications.dart';
import '../../../ui_kit/test_app.dart';

import 'package:mocktail/mocktail.dart';

class _MockOrders extends Mock implements OrderRepository {}

class _MockPayments extends Mock implements PaymentRepository {}

class _MockCheckout extends Mock implements CheckoutRepository {}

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

/// «Сервер»: статус оплаты заказа, который меняют PUT-ы и «банк».
class _Server {
  PaymentStatus status = PaymentStatus.pending;
  int gets = 0;
}

/// Таймеры cubit-а работают в виртуальном времени `testWidgets`:
/// `tester.pump(Duration)` сдвигает часы без реального ожидания.
void main() {
  setUpAll(() => registerFallbackValue(PaymentStatus.pending));

  late _Server server;
  late _MockPayments payments;
  late MockNotificationRepository notifications;

  QrPaymentCubit build({
    Duration poll = const Duration(seconds: 3),
    Duration timeout = const Duration(seconds: 10),
    Duration autoPay = const Duration(seconds: 60),
  }) {
    server = _Server();
    notifications = notificationsSink();
    final orders = _MockOrders();
    when(() => orders.getOrder('12')).thenAnswer((_) async {
      server.gets++;
      return Success(_order.copyWith(paymentStatus: server.status));
    });
    when(() => orders.updatePaymentStatus('12', any())).thenAnswer((inv) async {
      server.status = inv.positionalArguments[1] as PaymentStatus;
      return Success(_order.copyWith(paymentStatus: server.status));
    });
    payments = _MockPayments();
    when(() => payments.simulateQrBankPayment('12')).thenAnswer((_) async {
      if (server.status == PaymentStatus.pending) {
        server.status = PaymentStatus.paid;
      }
      return Success(server.status);
    });
    final checkout = _MockCheckout();
    when(checkout.fetchConfig).thenAnswer(
      (_) async => Success(
        CheckoutConfig(
          qrPollInterval: poll,
          qrTimeout: timeout,
          qrAutoPayDelay: autoPay,
        ),
      ),
    );
    return QrPaymentCubit(
      GetOrder(orders),
      GetCheckoutConfig(checkout),
      SimulateQrBankPayment(payments),
      ExpireQrPayment(orders),
      RestartQrPayment(orders),
      NotifyPaymentSucceeded(notifications),
    );
  }

  testWidgets('старт: ждём оплату, отсчёт идёт', (tester) async {
    final cubit = build();
    await cubit.start('12');

    expect(cubit.state.stage, QrPaymentStage.waiting);
    expect(cubit.state.remaining, const Duration(seconds: 10));

    await tester.pump(const Duration(seconds: 1));
    expect(cubit.state.remaining, const Duration(seconds: 9));
    await cubit.close();
  });

  testWidgets('опрос замечает оплату → paid', (tester) async {
    final cubit = build();
    await cubit.start('12');

    await tester.pump(const Duration(seconds: 3));
    expect(cubit.state.stage, QrPaymentStage.waiting);

    server.status = PaymentStatus.paid; // оплатили, например, через curl
    await tester.pump(const Duration(seconds: 3));

    expect(cubit.state.stage, QrPaymentStage.paid);
    // Таймеры остановлены: дальше ни опросов, ни второго уведомления.
    await tester.pump(const Duration(seconds: 30));
    verify(() => notifications.create(any())).called(1);
    await cubit.close();
  });

  testWidgets('автоимитация банка через qrAutoPayDelay → paid', (tester) async {
    final cubit = build(autoPay: const Duration(seconds: 5));
    await cubit.start('12');

    await tester.pump(const Duration(seconds: 4));
    verifyNever(() => payments.simulateQrBankPayment(any()));

    await tester.pump(const Duration(seconds: 1));
    verify(() => payments.simulateQrBankPayment('12')).called(1);
    expect(cubit.state.stage, QrPaymentStage.paid);
    await cubit.close();
  });

  testWidgets('таймаут → expired; «Повторить» → снова ждём', (tester) async {
    final cubit = build();
    await cubit.start('12');

    await tester.pump(const Duration(seconds: 10));
    expect(cubit.state.stage, QrPaymentStage.expired);
    expect(server.status, PaymentStatus.expired);
    verifyNever(() => notifications.create(any()));

    await cubit.retry();
    expect(server.status, PaymentStatus.pending);
    expect(cubit.state.stage, QrPaymentStage.waiting);
    expect(cubit.state.remaining, const Duration(seconds: 10));
    await cubit.close();
  });

  testWidgets('ушли с экрана (close) → опроса больше нет', (tester) async {
    final cubit = build(autoPay: const Duration(seconds: 5));
    await cubit.start('12');
    await tester.pump(const Duration(seconds: 3));
    final int getsBeforeClose = server.gets;

    await cubit.close();
    await tester.pump(const Duration(seconds: 30));

    expect(server.gets, getsBeforeClose);
    verifyNever(() => payments.simulateQrBankPayment(any()));
    expect(server.status, PaymentStatus.pending);
  });

  testWidgets('уже оплаченный заказ → сразу paid, без таймеров', (
    tester,
  ) async {
    final cubit = build();
    server.status = PaymentStatus.paid;
    await cubit.start('12');

    expect(cubit.state.stage, QrPaymentStage.paid);
    // Оплатили раньше — уведомление уже было тогда.
    verifyNever(() => notifications.create(any()));
    await cubit.close();
  });

  testWidgets('нет сети при загрузке → error', (tester) async {
    final cubit = build();
    final orders = _MockOrders();
    when(() => orders.getOrder(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    final checkout = _MockCheckout();
    when(checkout.fetchConfig)
        .thenAnswer((_) async => const Success(CheckoutConfig()));
    await cubit.close();
    final offline = QrPaymentCubit(
      GetOrder(orders),
      GetCheckoutConfig(checkout),
      SimulateQrBankPayment(payments),
      ExpireQrPayment(orders),
      RestartQrPayment(orders),
      NotifyPaymentSucceeded(notifications),
    );

    await offline.start('12');

    expect(offline.state.stage, QrPaymentStage.error);
    expect(offline.state.failure, isA<NetworkFailure>());
    await offline.close();
  });

  testWidgets('экран: QR и отсчёт, потом «истекло» и «Повторить»', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final cubit = build();
    final cart = buildTestCartCubit();
    await tester.pumpWidget(
      wrapWithApp(
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: cubit..start('12')),
            BlocProvider.value(value: cart),
          ],
          child: const QrPaymentPage(orderId: '12'),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('Код действует ещё 0:10'), findsOneWidget);

    await tester.pump(const Duration(seconds: 10));
    await tester.pump();

    expect(find.byType(QrImageView), findsNothing);
    expect(find.text('Время на оплату истекло'), findsOneWidget);

    await tester.tap(find.text('Повторить'));
    await tester.pump();
    await tester.pump();

    expect(find.byType(QrImageView), findsOneWidget);
    await cubit.close();
    await cart.close();
  });
}
