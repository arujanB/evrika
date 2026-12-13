import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:evrika_shop/features/orders/data/models/order_dto.dart';
import 'package:evrika_shop/features/orders/data/models/order_update_dto.dart';
import 'package:evrika_shop/features/orders/data/repositories/order_repository_impl.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_draft.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements OrdersRemoteDataSource {}

class _MockClock extends Mock implements Clock {}

final _now = DateTime.utc(2026, 12, 12, 10);

const _tv = CartItem(
  productId: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 7,
  imageUrl: 'https://img/tv.png',
  dcId: 'dc-astana',
  quantity: 1,
);

const _phone = CartItem(
  productId: 1,
  title: 'iPhone 9',
  price: 25000,
  stock: 10,
  dcId: 'dc-almaty',
  quantity: 2,
);

const _laptop = CartItem(
  productId: 80,
  title: 'MacBook',
  price: 900000,
  stock: 2,
  dcId: 'dc-astana',
  quantity: 1,
);

const _draft = OrderDraft(
  userId: 1,
  deliveryType: DeliveryType.pickup,
  storeId: 3,
  storeAddress: 'Астана, пр. Туран, 37',
  paymentMethod: PaymentMethod.qr,
  items: [_tv, _phone, _laptop],
);

/// Что вернул бы mockapi: тело запроса + id.
OrderDto _echo(Invocation inv) =>
    (inv.positionalArguments.single as OrderDto).copyWith(id: '12');

void main() {
  late _MockRemote remote;
  late OrderRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(OrderRepositoryImpl.buildOrderDto(_draft, _now));
    registerFallbackValue(const OrderUpdateDto());
  });

  setUp(() {
    remote = _MockRemote();
    final clock = _MockClock();
    when(clock.now).thenReturn(_now);
    repository = OrderRepositoryImpl(remote, clock);
  });

  group('buildOrderDto (имитация сервера)', () {
    test(
      'отправления по dcId в порядке корзины, статус accepted + история',
      () {
        final dto = OrderRepositoryImpl.buildOrderDto(_draft, _now);

        expect(dto.shipments.map((s) => (s.id, s.dcId)), [
          ('1', 'dc-astana'),
          ('2', 'dc-almaty'),
        ]);
        expect(dto.shipments[0].items.map((i) => i.productId), [10001, 80]);
        expect(dto.shipments[1].items.single.qty, 2);
        for (final s in dto.shipments) {
          expect(s.status, 'accepted');
          expect(s.history.single.status, 'accepted');
          expect(s.history.single.at, _now);
          expect(s.history.single.data, {
            'orderedAt': '2026-12-12T10:00:00.000Z',
          });
        }
      },
    );

    test('сумма — по текущим ценам × количество', () {
      final dto = OrderRepositoryImpl.buildOrderDto(_draft, _now);
      expect(dto.total, 649990 + 50000 + 900000);
    });

    test('QR и карта: ждёт оплаты', () {
      final dto = OrderRepositoryImpl.buildOrderDto(_draft, _now);
      expect(dto.status, 'awaiting_payment');
      expect(dto.paymentStatus, 'pending');
      expect(dto.paymentMethod, 'qr');
    });

    test('при получении: сразу в обработку', () {
      final dto = OrderRepositoryImpl.buildOrderDto(
        _draft.copyWith(paymentMethod: PaymentMethod.cash),
        _now,
      );
      expect(dto.status, 'processing');
      expect(dto.paymentStatus, 'pending');
    });

    test('самовывоз — только магазин, доставка — только адрес', () {
      final pickup = OrderRepositoryImpl.buildOrderDto(
        _draft.copyWith(address: 'лишний'),
        _now,
      ).toJson();
      expect(pickup['storeId'], 3);
      expect(pickup['storeAddress'], 'Астана, пр. Туран, 37');
      expect(pickup.containsKey('address'), isFalse);

      final delivery = OrderRepositoryImpl.buildOrderDto(
        _draft.copyWith(deliveryType: DeliveryType.delivery, address: 'Абая 1'),
        _now,
      ).toJson();
      expect(delivery['address'], 'Абая 1');
      expect(delivery.containsKey('storeId'), isFalse);
      expect(delivery.containsKey('storeAddress'), isFalse);
      expect(delivery['deliveryType'], 'delivery');
    });

    test('JSON как в README: без id, вложенные объекты — Map', () {
      final json = OrderRepositoryImpl.buildOrderDto(_draft, _now).toJson();

      expect(json.containsKey('id'), isFalse);
      expect(json['createdAt'], '2026-12-12T10:00:00.000Z');
      final shipment = (json['shipments'] as List).first as Map;
      expect(shipment['items'], [
        {
          'productId': 10001,
          'title': 'LG OLED55C4',
          'price': 649990,
          'qty': 1,
          'imageUrl': 'https://img/tv.png',
        },
        {
          'productId': 80,
          'title': 'MacBook',
          'price': 900000,
          'qty': 1,
          'imageUrl': null,
        },
      ]);
    });
  });

  group('createOrder', () {
    test('POST → entity с id от mockapi', () async {
      when(() => remote.createOrder(any()))
          .thenAnswer((inv) async => _echo(inv));

      final result = await repository.createOrder(_draft);

      final Order order = (result as Success<Order>).value;
      expect(order.id, '12');
      expect(order.status, OrderStatus.awaitingPayment);
      expect(order.paymentMethod, PaymentMethod.qr);
      expect(order.shipments, hasLength(2));
      expect(order.shipments.first.items.first.quantity, 1);
      final entry = order.shipments.first.history.single;
      expect(entry.status, ShipmentStatus.accepted);
      // Номер заказа подставляется из id, который назначил mockapi.
      expect(
        entry.details,
        ShipmentStatusDetails.accepted(
          orderNumber: '12',
          orderedAt: _now.toLocal(),
        ),
      );
    });

    test('нет сети → NetworkFailure', () async {
      when(() => remote.createOrder(any()))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.createOrder(_draft);

      expect((result as Err<Order>).failure, isA<NetworkFailure>());
    });

    test('500 → ServerFailure', () async {
      when(() => remote.createOrder(any()))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 500));

      final result = await repository.createOrder(_draft);

      expect(
        (result as Err<Order>).failure,
        isA<ServerFailure>().having((f) => f.statusCode, 'statusCode', 500),
      );
    });
  });

  group('updatePaymentStatus', () {
    late OrderDto stored;

    setUp(() {
      stored = OrderRepositoryImpl.buildOrderDto(
        _draft,
        _now,
      ).copyWith(id: '12');
      when(() => remote.updateOrder(any(), any())).thenAnswer((inv) async {
        final update = inv.positionalArguments[1] as OrderUpdateDto;
        return stored.copyWith(
          paymentStatus: update.paymentStatus ?? stored.paymentStatus,
          status: update.status ?? stored.status,
        );
      });
    });

    test('paid → заказ в обработку', () async {
      final result = await repository.updatePaymentStatus(
        '12',
        PaymentStatus.paid,
      );

      verify(
        () => remote.updateOrder(
          '12',
          const OrderUpdateDto(paymentStatus: 'paid', status: 'processing'),
        ),
      );
      final Order order = (result as Success<Order>).value;
      expect(order.paymentStatus, PaymentStatus.paid);
      expect(order.status, OrderStatus.processing);
    });

    test('expired → заказ всё ещё ждёт оплаты', () async {
      await repository.updatePaymentStatus('12', PaymentStatus.expired);

      verify(
        () => remote.updateOrder(
          '12',
          const OrderUpdateDto(
            paymentStatus: 'expired',
            status: 'awaiting_payment',
          ),
        ),
      );
    });
  });

  group('getOrder и маппинг', () {
    test('незнакомые строки → значения по умолчанию, без падения', () async {
      when(() => remote.getOrder('12')).thenAnswer(
        (_) async => OrderDto.fromJson({
          'id': '12',
          'userId': 1,
          'createdAt': '2026-12-12T10:00:00Z',
          'status': 'new_status',
          'paymentMethod': 'crypto',
          'paymentStatus': '???',
          'deliveryType': 'drone',
          'total': 100,
          'shipments': [
            {
              'id': '1',
              'dcId': 'dc-almaty',
              'status': 'in_transit',
              'items': [
                {'productId': 1, 'title': 'A', 'price': 100, 'qty': 1},
              ],
              'history': [
                {'status': 'teleported', 'at': '2026-12-12T10:00:00Z'},
              ],
            },
          ],
        }),
      );

      final Order order =
          ((await repository.getOrder('12')) as Success<Order>).value;

      expect(order.status, OrderStatus.processing);
      expect(order.paymentMethod, PaymentMethod.card);
      expect(order.paymentStatus, PaymentStatus.pending);
      expect(order.deliveryType, DeliveryType.pickup);
      // Старые статусы (`in_transit`) и незнакомые → accepted.
      expect(order.shipments.single.status, ShipmentStatus.accepted);
      expect(
        order.shipments.single.history.single.status,
        ShipmentStatus.accepted,
      );
    });

    test('ответ не того формата → ServerFailure', () async {
      when(() => remote.getOrder('12'))
          .thenThrow(const FormatException('bad json'));

      final result = await repository.getOrder('12');

      expect((result as Err<Order>).failure, isA<ServerFailure>());
    });
  });
}
