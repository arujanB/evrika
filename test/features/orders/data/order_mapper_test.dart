import 'package:evrika_shop/features/orders/data/mappers/order_mapper.dart';
import 'package:evrika_shop/features/orders/data/models/order_dto.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:flutter_test/flutter_test.dart';

final _at = DateTime.utc(2026, 12, 13, 9).toLocal();
final _orderedAt = DateTime.utc(2026, 12, 12, 10).toLocal();

/// По одному примеру данных на каждый из 8 статусов.
final List<ShipmentStatusDetails> _allDetails = [
  ShipmentStatusDetails.accepted(orderNumber: '12', orderedAt: _orderedAt),
  const ShipmentStatusDetails.processed(),
  const ShipmentStatusDetails.assembled(),
  const ShipmentStatusDetails.handedToCourier(courierService: 'Evrika Express'),
  const ShipmentStatusDetails.atSortingCenter(
    centerName: 'СЦ Алматы-Север',
    city: 'Алматы',
  ),
  ShipmentStatusDetails.outForDelivery(
    expectedDate: DateTime.utc(2026, 12, 14).toLocal(),
  ),
  ShipmentStatusDetails.awaitingCustomer(
    pickupCode: '482915',
    pickupAddress: 'Алматы, пр. Абая, 44',
    windowFrom: DateTime.utc(2026, 12, 13, 10).toLocal(),
    windowTo: DateTime.utc(2026, 12, 13, 12).toLocal(),
  ),
  ShipmentStatusDetails.delivered(deliveredAt: _at),
];

ShipmentStatusDetails _read(ShipmentStatus status, Map<String, dynamic> data) =>
    ShipmentDetailsCodec.fromData(
      status,
      data,
      at: _at,
      orderNumber: '12',
      orderedAt: _orderedAt,
    );

void main() {
  test('ровно 8 статусов, у каждого свой вариант данных', () {
    expect(ShipmentStatus.values, hasLength(8));
    expect(_allDetails.map((d) => d.status), ShipmentStatus.values);
  });

  test('коды статусов в JSON и обратно', () {
    expect(ShipmentStatus.values.map(OrderCodes.shipmentStatus), [
      'accepted',
      'processed',
      'assembled',
      'handed_to_courier',
      'at_sorting_center',
      'out_for_delivery',
      'awaiting_customer',
      'delivered',
    ]);
    for (final ShipmentStatus s in ShipmentStatus.values) {
      expect(OrderCodes.parseShipmentStatus(OrderCodes.shipmentStatus(s)), s);
    }
    expect(
      OrderCodes.parseShipmentStatus('teleported'),
      ShipmentStatus.accepted,
    );
  });

  test('next: по порядку, у delivered следующего нет', () {
    expect(ShipmentStatus.accepted.next, ShipmentStatus.processed);
    expect(ShipmentStatus.awaitingCustomer.next, ShipmentStatus.delivered);
    expect(ShipmentStatus.delivered.next, isNull);
  });

  test('данные каждого статуса: toData → fromData без потерь', () {
    for (final ShipmentStatusDetails details in _allDetails) {
      final data = ShipmentDetailsCodec.toData(details);
      expect(_read(details.status, data), details, reason: '$details');
    }
  });

  test('номер заказа в data не пишется: его берут из id заказа', () {
    expect(ShipmentDetailsCodec.toData(_allDetails.first), {
      'orderedAt': '2026-12-12T10:00:00.000Z',
    });
  });

  test('пустой или кривой data → безопасные значения', () {
    expect(
      _read(ShipmentStatus.handedToCourier, {'courierService': 42}),
      const ShipmentStatusDetails.handedToCourier(courierService: ''),
    );
    expect(
      _read(ShipmentStatus.delivered, {'deliveredAt': 'вчера'}),
      ShipmentStatusDetails.delivered(deliveredAt: _at),
    );
    expect(
      _read(ShipmentStatus.accepted, {}),
      ShipmentStatusDetails.accepted(orderNumber: '12', orderedAt: _orderedAt),
    );
  });

  test('OrderDto → Order: история с данными, вручено N из M', () {
    final order = OrderDto.fromJson({
      'id': '12',
      'userId': 1,
      'createdAt': '2026-12-12T10:00:00Z',
      'status': 'processing',
      'paymentMethod': 'card',
      'paymentStatus': 'paid',
      'deliveryType': 'pickup',
      'storeId': 1,
      'storeAddress': 'Алматы, пр. Абая, 44',
      'total': 100,
      'shipments': [
        {
          'id': '1',
          'dcId': 'dc-almaty',
          'status': 'delivered',
          'history': [
            {
              'status': 'accepted',
              'at': '2026-12-12T10:00:00Z',
              'data': <String, dynamic>{},
            },
            {
              'status': 'handed_to_courier',
              'at': '2026-12-12T11:00:00Z',
              'data': {'courierService': 'Evrika Express'},
            },
            {'status': 'delivered', 'at': '2026-12-12T12:00:00Z'},
          ],
        },
        {'id': '2', 'dcId': 'dc-astana', 'status': 'assembled'},
      ],
    }).toEntity();

    expect(order.storeAddress, 'Алматы, пр. Абая, 44');
    expect(order.deliveredShipments, 1);
    expect(order.isDelivered, isFalse);
    final first = order.shipments.first;
    expect(
      first.entryFor(ShipmentStatus.handedToCourier)?.details,
      const ShipmentStatusDetails.handedToCourier(
        courierService: 'Evrika Express',
      ),
    );
    expect(first.entryFor(ShipmentStatus.processed), isNull);
  });
}
