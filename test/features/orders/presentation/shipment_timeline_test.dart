import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/presentation/widgets/shipment_timeline.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui_kit/test_app.dart';

const _titles = [
  'Принят',
  'Обработан',
  'Собран',
  'Передан курьеру',
  'Передан в сортировочный центр',
  'Едет к покупателю',
  'Ожидает покупателя',
  'Вручён',
];

DateTime _t(int minute) => DateTime(2026, 12, 13, 14, minute);

/// История до статуса [current] включительно, с данными каждого статуса.
Shipment _shipment(ShipmentStatus current, {bool delivery = false}) {
  final List<ShipmentStatusDetails> all = [
    ShipmentStatusDetails.accepted(orderNumber: '12', orderedAt: _t(0)),
    const ShipmentStatusDetails.processed(),
    const ShipmentStatusDetails.assembled(),
    const ShipmentStatusDetails.handedToCourier(courierService: 'Dala Courier'),
    const ShipmentStatusDetails.atSortingCenter(
      centerName: 'СЦ Алматы-Север',
      city: 'Алматы',
    ),
    ShipmentStatusDetails.outForDelivery(expectedDate: DateTime(2026, 12, 14)),
    delivery
        ? ShipmentStatusDetails.awaitingCustomer(
            pickupCode: '482915',
            windowFrom: DateTime(2026, 12, 13, 16),
            windowTo: DateTime(2026, 12, 13, 18),
          )
        : const ShipmentStatusDetails.awaitingCustomer(
            pickupCode: '482915',
            pickupAddress: 'Алматы, пр. Абая, 44',
          ),
    ShipmentStatusDetails.delivered(deliveredAt: _t(7)),
  ];
  return Shipment(
    id: '1',
    dcId: 'dc-almaty',
    status: current,
    items: const [],
    history: [
      for (final (int i, ShipmentStatusDetails d) in all.indexed)
        if (i <= current.index) ShipmentHistoryEntry(at: _t(i), details: d),
    ],
  );
}

Future<void> _pump(WidgetTester tester, Shipment shipment) => tester.pumpWidget(
  wrapWithApp(
    SingleChildScrollView(child: ShipmentTimeline(shipment: shipment)),
  ),
);

Finder _stage(TimelineStage stage) =>
    find.byKey(ValueKey('timeline-${stage.name}'));

void main() {
  testWidgets('все 8 статусов по порядку', (tester) async {
    await _pump(tester, _shipment(ShipmentStatus.accepted));

    double lastY = -1;
    for (final String title in _titles) {
      expect(find.text(title), findsOneWidget, reason: title);
      final double y = tester.getTopLeft(find.text(title)).dy;
      expect(y, greaterThan(lastY), reason: 'порядок: $title');
      lastY = y;
    }
  });

  testWidgets('пройденные, текущий и будущие', (tester) async {
    await _pump(tester, _shipment(ShipmentStatus.handedToCourier));

    expect(_stage(TimelineStage.done), findsNWidgets(3));
    expect(_stage(TimelineStage.current), findsOneWidget);
    expect(_stage(TimelineStage.upcoming), findsNWidgets(4));
    // У пройденных — галочка.
    expect(find.byIcon(Icons.check), findsNWidgets(3));
    // Текущий — в своей строке.
    expect(
      find.descendant(
        of: find.byKey(const ValueKey(ShipmentStatus.handedToCourier)),
        matching: _stage(TimelineStage.current),
      ),
      findsOneWidget,
    );
  });

  testWidgets('данные пройденных и текущего статусов видны', (tester) async {
    await _pump(tester, _shipment(ShipmentStatus.outForDelivery));

    expect(find.text('Заказ №12 от 13 дек. 2026'), findsOneWidget);
    expect(find.text('Подтверждён магазином'), findsOneWidget);
    expect(find.text('Собран на складе'), findsOneWidget);
    expect(find.text('Курьерская служба: Dala Courier'), findsOneWidget);
    expect(find.text('СЦ Алматы-Север, г. Алматы'), findsOneWidget);
    expect(find.text('Ожидаемая дата доставки: 14 декабря'), findsOneWidget);
    // Время смены статуса.
    expect(find.text('13 дек., 14:05'), findsOneWidget);
    // Будущий статус — без кода и данных.
    expect(find.byKey(const ValueKey('pickup-code')), findsNothing);
  });

  testWidgets('«Ожидает покупателя»: крупный код и адрес пункта', (
    tester,
  ) async {
    await _pump(tester, _shipment(ShipmentStatus.awaitingCustomer));

    final code = find.byKey(const ValueKey('pickup-code'));
    expect(code, findsOneWidget);
    expect(
      find.descendant(of: code, matching: find.text('482915')),
      findsOneWidget,
    );
    expect(find.text('Код получения'), findsOneWidget);
    expect(find.text('Пункт выдачи: Алматы, пр. Абая, 44'), findsOneWidget);

    final Text codeText = tester.widget(find.text('482915'));
    final double? size = codeText.style?.fontSize;
    final double? body = Theme.of(tester.element(code))
        .textTheme
        .bodyMedium
        ?.fontSize;
    expect(size, greaterThan(body ?? 14));
  });

  testWidgets('доставка курьером: окно доставки вместо адреса', (tester) async {
    await _pump(
      tester,
      _shipment(ShipmentStatus.awaitingCustomer, delivery: true),
    );

    expect(find.text('Окно доставки: 13 дек., 16:00–18:00'), findsOneWidget);
    expect(find.textContaining('Пункт выдачи'), findsNothing);
  });

  testWidgets('вручено: все статусы пройдены, кода больше нет', (tester) async {
    await _pump(tester, _shipment(ShipmentStatus.delivered));

    expect(_stage(TimelineStage.done), findsNWidgets(8));
    expect(_stage(TimelineStage.current), findsNothing);
    expect(_stage(TimelineStage.upcoming), findsNothing);
    expect(find.byKey(const ValueKey('pickup-code')), findsNothing);
    expect(find.text('Вручён 13 дек. 2026, 14:07'), findsOneWidget);
  });

  test('stageOf', () {
    final s = _shipment(ShipmentStatus.assembled);
    expect(ShipmentStatus.values.map((v) => ShipmentTimeline.stageOf(s, v)), [
      TimelineStage.done,
      TimelineStage.done,
      TimelineStage.current,
      ...List.filled(5, TimelineStage.upcoming),
    ]);
  });
}
