import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cache_codec.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/orders/data/datasources/orders_local_data_source.dart';
import 'package:evrika_shop/features/orders/data/datasources/orders_remote_data_source.dart';
import 'package:evrika_shop/features/orders/data/logistics/logistics_simulator.dart';
import 'package:evrika_shop/features/orders/data/models/order_dto.dart';
import 'package:evrika_shop/features/orders/data/models/order_update_dto.dart';
import 'package:evrika_shop/features/orders/data/orders_changes.dart';
import 'package:evrika_shop/features/orders/data/repositories/order_repository_impl.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_draft.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements OrdersRemoteDataSource {}

class _MockLocal extends Mock implements OrdersLocalDataSource {}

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

/// Сохранённый на сервере заказ (как вернул бы mockapi).
OrderDto _stored({
  String id = '12',
  int userId = 1,
  String paymentStatus = 'paid',
  DateTime? createdAt,
}) => OrderRepositoryImpl.buildOrderDto(
  _draft.copyWith(userId: userId),
  createdAt ?? _now,
).copyWith(id: id, paymentStatus: paymentStatus, status: 'processing');

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late _MockClock clock;
  late OrdersChanges changes;
  late OrderRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(OrderRepositoryImpl.buildOrderDto(_draft, _now));
    registerFallbackValue(const OrderUpdateDto());
  });

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    clock = _MockClock();
    changes = OrdersChanges();
    when(clock.now).thenReturn(_now);
    when(() => local.writeList(any(), any())).thenAnswer((_) async {});
    when(() => local.writeItem(any(), any())).thenAnswer((_) async {});
    when(() => local.readAllLists()).thenReturn(const []);
    repository = OrderRepositoryImpl(
      remote,
      local,
      const LogisticsSimulator(),
      changes,
      clock,
    );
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
    test(
      'POST → entity с id от mockapi, событие «заказы изменились»',
      () async {
        when(() => remote.createOrder(any()))
            .thenAnswer((inv) async => _echo(inv));
        final changed = expectLater(changes.stream, emits(null));

        final result = await repository.createOrder(_draft);
        await changed;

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
      },
    );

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

  group('fetchOrders (сеть + кэш + логистика)', () {
    void answerList(List<OrderDto> orders) {
      when(
        () => remote.getOrders(
          userId: any(named: 'userId'),
          sortBy: any(named: 'sortBy'),
          order: any(named: 'order'),
        ),
      ).thenAnswer((_) async => orders);
    }

    test('только мои заказы, новые сверху, кэш записан', () async {
      answerList([
        _stored(id: '1', createdAt: _now.subtract(const Duration(seconds: 10))),
        _stored(id: '2', userId: 10), // подстрока «1» — не мой
        _stored(id: '3'),
      ]);
      // Время ещё не пришло — логистика ничего не меняет.
      when(clock.now).thenReturn(_now.add(const Duration(seconds: 5)));

      final result = await repository.fetchOrders(1);

      final value = (result as Success<Cached<List<Order>>>).value;
      expect(value.data.map((o) => o.id), ['3', '1']);
      verify(
        () => remote.getOrders(userId: 1, sortBy: 'createdAt', order: 'desc'),
      );
      verifyNever(() => remote.updateOrder(any(), any()));
      final raw =
          verify(() => local.writeList(1, captureAny())).captured.single
              as String;
      final payload = CacheCodec.decode(raw)?.payload as List<Object?>;
      expect(payload, hasLength(2));
    });

    test('404 от mockapi → пустой список', () async {
      when(
        () => remote.getOrders(
          userId: any(named: 'userId'),
          sortBy: any(named: 'sortBy'),
          order: any(named: 'order'),
        ),
      ).thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchOrders(1);

      expect((result as Success<Cached<List<Order>>>).value.data, isEmpty);
    });

    test('нет сети → NetworkFailure, кэш не трогаем', () async {
      when(
        () => remote.getOrders(
          userId: any(named: 'userId'),
          sortBy: any(named: 'sortBy'),
          order: any(named: 'order'),
        ),
      ).thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchOrders(1);

      expect(
        (result as Err<Cached<List<Order>>>).failure,
        isA<NetworkFailure>(),
      );
      verifyNever(() => local.writeList(any(), any()));
    });

    test('прошло ≥ 20 с: PUT со сдвинутыми отправлениями, в ответе — '
        'новый статус', () async {
      answerList([_stored()]);
      when(clock.now).thenReturn(_now.add(LogisticsSimulator.stepInterval));
      when(() => remote.updateOrder(any(), any())).thenAnswer((inv) async {
        final update = inv.positionalArguments[1] as OrderUpdateDto;
        return _stored().copyWith(shipments: update.shipments ?? const []);
      });

      final result = await repository.fetchOrders(1);

      final update =
          verify(() => remote.updateOrder('12', captureAny())).captured.single
              as OrderUpdateDto;
      expect(update.shipments?.map((s) => s.status), [
        'processed',
        'processed',
      ]);
      expect(update.status, 'processing');
      final order = (result as Success<Cached<List<Order>>>).value.data.single;
      expect(order.shipments.first.status, ShipmentStatus.processed);
    });

    test('неоплаченный заказ: PUT не делаем', () async {
      answerList([_stored(paymentStatus: 'pending')]);
      when(clock.now).thenReturn(_now.add(const Duration(hours: 1)));

      await repository.fetchOrders(1);

      verifyNever(() => remote.updateOrder(any(), any()));
    });

    test('PUT упал — заказ как был, список всё равно есть', () async {
      answerList([_stored()]);
      when(clock.now).thenReturn(_now.add(LogisticsSimulator.stepInterval));
      when(() => remote.updateOrder(any(), any()))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchOrders(1);

      final order = (result as Success<Cached<List<Order>>>).value.data.single;
      expect(order.shipments.first.status, ShipmentStatus.accepted);
    });
  });

  group('кэш', () {
    test('getCachedOrders: нет записи → null', () async {
      when(() => local.readList(1)).thenReturn(null);

      final result = await repository.getCachedOrders(1);

      expect((result as Success<Cached<List<Order>>?>).value, isNull);
    });

    test('getCachedOrders: данные и время сохранения', () async {
      when(() => local.readList(1))
          .thenReturn(CacheCodec.encode(_now, [_stored().toJson()]));

      final value = ((await repository.getCachedOrders(
        1,
      )) as Success<Cached<List<Order>>?>).value;

      expect(value?.data.single.id, '12');
      expect(value?.updatedAt, _now.toLocal());
      expect(
        value?.data.single.shipments.first.history.single.status,
        ShipmentStatus.accepted,
      );
    });

    test('испорченный кэш → CacheFailure', () async {
      when(() => local.readList(1)).thenReturn('{not json');

      final result = await repository.getCachedOrders(1);

      expect(
        (result as Err<Cached<List<Order>>?>).failure,
        isA<CacheFailure>(),
      );
    });

    test('getCachedOrder: сначала item, иначе ищем в списках', () async {
      when(() => local.readItem('12')).thenReturn(null);
      when(() => local.readAllLists()).thenReturn([
        CacheCodec.encode(_now, [
          _stored(id: '7').toJson(),
          _stored().toJson(),
        ]),
      ]);

      final fromList = ((await repository.getCachedOrder(
        '12',
      )) as Success<Cached<Order>?>).value;
      expect(fromList?.data.id, '12');

      when(() => local.readItem('12')).thenReturn(
        CacheCodec.encode(_now, _stored(paymentStatus: 'pending').toJson()),
      );
      final fromItem = ((await repository.getCachedOrder(
        '12',
      )) as Success<Cached<Order>?>).value;
      expect(fromItem?.data.paymentStatus, PaymentStatus.pending);
    });

    test('getCachedOrder: нигде нет → null', () async {
      when(() => local.readItem('99')).thenReturn(null);

      final result = await repository.getCachedOrder('99');

      expect((result as Success<Cached<Order>?>).value, isNull);
    });
  });

  group('fetchOrder', () {
    test('сеть → логистика → кэш item', () async {
      when(() => remote.getOrder('12')).thenAnswer((_) async => _stored());
      when(clock.now).thenReturn(_now.add(const Duration(seconds: 3)));

      final result = await repository.fetchOrder('12');

      final value = (result as Success<Cached<Order>>).value;
      expect(value.data.id, '12');
      expect(value.updatedAt, _now.add(const Duration(seconds: 3)));
      verify(() => local.writeItem('12', any())).called(1);
    });

    test('нет сети → NetworkFailure', () async {
      when(() => remote.getOrder('12'))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchOrder('12');

      expect((result as Err<Cached<Order>>).failure, isA<NetworkFailure>());
      verifyNever(() => local.writeItem(any(), any()));
    });
  });
}
