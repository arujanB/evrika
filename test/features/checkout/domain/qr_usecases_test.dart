import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/checkout/domain/qr_payload.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/expire_qr_payment.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/restart_qr_payment.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/simulate_qr_bank_payment.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockOrders extends Mock implements OrderRepository {}

class _MockPayments extends Mock implements PaymentRepository {}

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
  late _MockOrders orders;

  setUpAll(() => registerFallbackValue(PaymentStatus.pending));

  setUp(() {
    orders = _MockOrders();
    when(() => orders.updatePaymentStatus(any(), any())).thenAnswer(
      (inv) async => Success(
        _order.copyWith(
          paymentStatus: inv.positionalArguments[1] as PaymentStatus,
        ),
      ),
    );
  });

  test('payload QR — evrika://pay/<id>', () {
    expect(qrPaymentPayload('12'), 'evrika://pay/12');
  });

  group('ExpireQrPayment', () {
    test('всё ещё pending → expired', () async {
      when(() => orders.getOrder('12'))
          .thenAnswer((_) async => Success(_order));

      final result = await ExpireQrPayment(orders)('12');

      expect((result as Success<PaymentStatus>).value, PaymentStatus.expired);
      verify(() => orders.updatePaymentStatus('12', PaymentStatus.expired));
    });

    test('банк успел оплатить → paid, ничего не портим', () async {
      when(() => orders.getOrder('12')).thenAnswer(
        (_) async =>
            Success(_order.copyWith(paymentStatus: PaymentStatus.paid)),
      );

      final result = await ExpireQrPayment(orders)('12');

      expect((result as Success<PaymentStatus>).value, PaymentStatus.paid);
      verifyNever(() => orders.updatePaymentStatus(any(), any()));
    });

    test('PUT не прошёл → Failure', () async {
      when(() => orders.getOrder('12'))
          .thenAnswer((_) async => Success(_order));
      when(() => orders.updatePaymentStatus(any(), any()))
          .thenAnswer((_) async => const Err(NetworkFailure()));

      final result = await ExpireQrPayment(orders)('12');

      expect((result as Err<PaymentStatus>).failure, isA<NetworkFailure>());
    });
  });

  test('RestartQrPayment → снова pending', () async {
    final result = await RestartQrPayment(orders)('12');

    expect(
      (result as Success<Order>).value.paymentStatus,
      PaymentStatus.pending,
    );
    verify(() => orders.updatePaymentStatus('12', PaymentStatus.pending));
  });

  test('SimulateQrBankPayment передаёт в репозиторий', () async {
    final payments = _MockPayments();
    when(() => payments.simulateQrBankPayment('12'))
        .thenAnswer((_) async => const Success(PaymentStatus.paid));

    final result = await SimulateQrBankPayment(payments)('12');

    expect((result as Success<PaymentStatus>).value, PaymentStatus.paid);
  });
}
