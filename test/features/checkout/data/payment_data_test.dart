import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/checkout/data/datasources/fake_acquirer_data_source.dart';
import 'package:evrika_shop/features/checkout/data/repositories/payment_repository_impl.dart';
import 'package:evrika_shop/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:evrika_shop/features/orders/data/models/order_dto.dart';
import 'package:evrika_shop/features/orders/data/models/order_update_dto.dart';
import 'package:evrika_shop/features/orders/data/orders_changes.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements OrdersRemoteDataSource {}

final _stored = OrderDto(
  id: '12',
  userId: 1,
  createdAt: DateTime.utc(2026, 12, 12),
  status: 'awaiting_payment',
  paymentMethod: 'card',
  paymentStatus: 'pending',
  deliveryType: 'pickup',
  storeId: 1,
  total: 100,
);

void main() {
  late _MockRemote remote;
  late PaymentRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(const OrderUpdateDto()));

  late OrdersChanges changes;

  setUp(() {
    remote = _MockRemote();
    // mockapi обновляет переданные поля и отдаёт заказ целиком.
    when(() => remote.updateOrder(any(), any())).thenAnswer((inv) async {
      final update = inv.positionalArguments[1] as OrderUpdateDto;
      return _stored.copyWith(
        paymentStatus: update.paymentStatus ?? _stored.paymentStatus,
        status: update.status ?? _stored.status,
      );
    });
    changes = OrdersChanges();
    repository = PaymentRepositoryImpl(
      FakeAcquirerDataSource(remote, bankDelay: Duration.zero),
      changes,
    );
  });

  test('обычная карта → PUT paid + processing → paid', () async {
    final changed = expectLater(changes.stream, emits(null));
    final result = await repository.payByCard('12', '4242424242424242');
    await changed;

    expect((result as Success<PaymentStatus>).value, PaymentStatus.paid);
    verify(
      () => remote.updateOrder(
        '12',
        const OrderUpdateDto(paymentStatus: 'paid', status: 'processing'),
      ),
    ).called(1);
  });

  test('тестовая карта 4000 0000 0000 0002 → отказ банка', () async {
    final result = await repository.payByCard('12', '4000000000000002');

    expect((result as Success<PaymentStatus>).value, PaymentStatus.failed);
    verify(
      () => remote.updateOrder(
        '12',
        const OrderUpdateDto(
          paymentStatus: 'failed',
          status: 'awaiting_payment',
        ),
      ),
    ).called(1);
  });

  test('в PUT уходят только статусы — данных карты нет', () async {
    await repository.payByCard('12', '4242424242424242');

    final body =
        verify(() => remote.updateOrder('12', captureAny())).captured.single
            as OrderUpdateDto;
    expect(body.toJson().keys, unorderedEquals(['paymentStatus', 'status']));
    expect(body.toJson().values.join(), isNot(contains('4242')));
  });

  test('нет сети → NetworkFailure', () async {
    when(() => remote.updateOrder(any(), any()))
        .thenThrow(dioError(DioExceptionType.connectionTimeout));

    final result = await repository.payByCard('12', '4242424242424242');

    expect((result as Err<PaymentStatus>).failure, isA<NetworkFailure>());
  });

  group('QR: имитация банка', () {
    test('заказ ждёт оплаты → PUT paid', () async {
      when(() => remote.getOrder('12')).thenAnswer((_) async => _stored);

      final result = await repository.simulateQrBankPayment('12');

      expect((result as Success<PaymentStatus>).value, PaymentStatus.paid);
      verify(
        () => remote.updateOrder(
          '12',
          const OrderUpdateDto(paymentStatus: 'paid', status: 'processing'),
        ),
      ).called(1);
    });

    test('QR уже истёк → ничего не меняем', () async {
      when(() => remote.getOrder('12'))
          .thenAnswer((_) async => _stored.copyWith(paymentStatus: 'expired'));

      final result = await repository.simulateQrBankPayment('12');

      expect((result as Success<PaymentStatus>).value, PaymentStatus.expired);
      verifyNever(() => remote.updateOrder(any(), any()));
    });
  });
}
