import 'package:evrika_shop/features/orders/data/logistics/demo_logistics.dart';
import 'package:evrika_shop/features/orders/data/logistics/logistics_simulator.dart';
import 'package:evrika_shop/features/orders/data/mappers/order_mapper.dart';
import 'package:evrika_shop/features/orders/data/models/order_dto.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';

final _created = DateTime.utc(2026, 12, 13, 10);
const _step = LogisticsSimulator.stepInterval;
const _simulator = LogisticsSimulator();

ShipmentDto _shipment(String id, String dcId, {DateTime? at}) => ShipmentDto(
  id: id,
  dcId: dcId,
  status: 'accepted',
  history: [ShipmentHistoryDto(status: 'accepted', at: at ?? _created)],
);

OrderDto _order({
  String paymentStatus = 'paid',
  String paymentMethod = 'card',
  String status = 'processing',
  String deliveryType = 'pickup',
  List<ShipmentDto>? shipments,
}) => OrderDto(
  id: '12',
  userId: 1,
  createdAt: _created,
  status: status,
  paymentMethod: paymentMethod,
  paymentStatus: paymentStatus,
  deliveryType: deliveryType,
  storeId: deliveryType == 'pickup' ? 1 : null,
  storeAddress: deliveryType == 'pickup' ? 'Алматы, пр. Абая, 44' : null,
  address: deliveryType == 'delivery' ? 'Абая 1' : null,
  total: 100,
  shipments: shipments ?? [_shipment('1', 'dc-almaty')],
);

/// Прогнать имитацию [steps] раз, каждый раз через [_step].
(OrderDto, DateTime) _run(OrderDto order, int steps) {
  DateTime now = _created;
  for (int i = 0; i < steps; i++) {
    now = now.add(_step);
    order = _simulator.advance(order, now) ?? order;
  }
  return (order, now);
}

ShipmentStatusDetails _lastDetails(OrderDto order, {int shipment = 0}) =>
    order.toEntity().shipments[shipment].history.last.details;

void main() {
  test('неоплаченный заказ не двигается', () {
    for (final String payment in ['pending', 'failed', 'expired']) {
      final order = _order(paymentStatus: payment, status: 'awaiting_payment');
      expect(_simulator.advance(order, _created.add(_step * 10)), isNull);
    }
  });

  test('отменённый заказ не двигается', () {
    expect(
      _simulator.advance(_order(status: 'cancelled'), _created.add(_step)),
      isNull,
    );
  });

  test('меньше 20 секунд с прошлого статуса — без изменений', () {
    final order = _order();
    expect(
      _simulator.advance(order, _created.add(const Duration(seconds: 19))),
      isNull,
    );
  });

  test('ровно 20 секунд — ровно один шаг, даже если прошёл час', () {
    final moved = _simulator.advance(_order(), _created.add(_step));
    expect(moved?.shipments.single.status, 'processed');
    expect(moved?.shipments.single.history, hasLength(2));

    final later = _simulator.advance(
      _order(),
      _created.add(const Duration(hours: 1)),
    );
    expect(later?.shipments.single.status, 'processed');
  });

  test('новая запись истории: статус и время now', () {
    final now = _created.add(_step);
    final moved = _simulator.advance(_order(), now);
    final entry = moved?.shipments.single.history.last;
    expect(entry?.status, 'processed');
    expect(entry?.at, now);
  });

  test('проходит все 8 статусов по порядку с данными каждого', () {
    OrderDto order = _order();
    final List<ShipmentStatusDetails> seen = [];
    DateTime now = _created;
    for (int i = 0; i < 7; i++) {
      now = now.add(_step);
      order = _simulator.advance(order, now) ?? order;
      seen.add(_lastDetails(order));
    }
    expect(seen.map((d) => d.status), ShipmentStatus.values.skip(1));

    final int seed = DemoLogistics.seed('12', '1');
    expect(
      seen[2],
      ShipmentStatusDetails.handedToCourier(
        courierService: DemoLogistics.courierService(seed),
      ),
    );
    expect(
      seen[3],
      const ShipmentStatusDetails.atSortingCenter(
        centerName: 'СЦ Алматы-Север',
        city: 'Алматы',
      ),
    );
    final expected = (seen[4] as OutForDeliveryDetails).expectedDate;
    expect(expected.isAfter(now.subtract(_step * 3)), isTrue);
    final awaiting = seen[5] as AwaitingCustomerDetails;
    expect(awaiting.pickupCode, matches(RegExp(r'^[1-9]\d{5}$')));
    expect(awaiting.pickupAddress, 'Алматы, пр. Абая, 44');
    expect(awaiting.windowFrom, isNull);
    expect(
      seen[6],
      ShipmentStatusDetails.delivered(deliveredAt: now.toLocal()),
    );
  });

  test('delivered — конечный статус: дальше ничего не меняется', () {
    final (OrderDto order, DateTime now) = _run(_order(), 7);
    expect(order.shipments.single.status, 'delivered');
    expect(_simulator.advance(order, now.add(_step * 5)), isNull);
  });

  test('все отправления вручены → заказ completed', () {
    final (OrderDto order, _) = _run(_order(), 7);
    expect(order.status, 'completed');
    expect(order.toEntity().isDelivered, isTrue);
  });

  test('при получении: двигается без оплаты, при вручении — paid', () {
    final cash = _order(paymentMethod: 'cash', paymentStatus: 'pending');
    final (OrderDto afterSix, _) = _run(cash, 6);
    expect(afterSix.shipments.single.status, 'awaiting_customer');
    expect(afterSix.paymentStatus, 'pending');

    final (OrderDto done, _) = _run(cash, 7);
    expect(done.status, 'completed');
    expect(done.paymentStatus, 'paid');
  });

  test('доставка: вместо адреса пункта — окно доставки', () {
    final (OrderDto order, _) = _run(_order(deliveryType: 'delivery'), 6);
    final details = _lastDetails(order) as AwaitingCustomerDetails;
    expect(details.pickupAddress, isNull);
    final from = details.windowFrom;
    final to = details.windowTo;
    expect(from, isNotNull);
    expect(to?.difference(from ?? DateTime(0)), DemoLogistics.windowLength);
  });

  test('отправления двигаются независимо, заказ ещё не completed', () {
    final order = _order(
      shipments: [
        _shipment('1', 'dc-almaty'),
        // Второе приняли позже: на первом шаге ему ещё рано.
        _shipment('2', 'dc-astana', at: _created.add(_step)),
      ],
    );

    final moved = _simulator.advance(order, _created.add(_step));

    expect(moved?.shipments.map((s) => s.status), ['processed', 'accepted']);
    expect(moved?.status, 'processing');
  });

  test('одно вручено, другое нет — заказ не completed', () {
    final order = _order(
      shipments: [
        _shipment('1', 'dc-almaty'),
        _shipment('2', 'dc-astana', at: _created.add(_step)),
      ],
    );
    final (OrderDto after, _) = _run(order, 7);
    expect(after.shipments.map((s) => s.status), [
      'delivered',
      'awaiting_customer',
    ]);
    expect(after.status, 'processing');
    expect(after.toEntity().deliveredShipments, 1);
  });

  test('демо-данные детерминированы: тот же заказ — тот же код', () {
    final (OrderDto a, _) = _run(_order(), 6);
    final (OrderDto b, _) = _run(_order(), 6);
    expect(_lastDetails(a), _lastDetails(b));
    expect(DemoLogistics.seed('12', '1'), isNot(DemoLogistics.seed('12', '2')));
  });

  test('незнакомый РЦ → СЦ по умолчанию', () {
    expect(DemoLogistics.sortingCenter('dc-mars'), (
      'СЦ Караганда-Центр',
      'Караганда',
    ));
  });
}
