import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/checkout/domain/repositories/payment_repository.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/pay_by_card.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/card_payment_cubit.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_payment_succeeded.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart';
import 'package:evrika_shop/features/orders/presentation/widgets/shipment_timeline.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_auth.dart';
import '../../../helpers/test_notifications.dart';
import '../../../helpers/test_orders.dart';

class _MockPayments extends Mock implements PaymentRepository {}

Finder _tab(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

const _inCart = CartItem(
  productId: 1,
  title: 'iPhone 9',
  price: 25000,
  stock: 10,
  dcId: 'dc-almaty',
  quantity: 1,
);

void main() {
  final unpaid = testOrder(
    paymentStatus: PaymentStatus.pending,
    status: OrderStatus.awaitingPayment,
  );

  testWidgets('список → заказ: отправление с лентой статусов', (tester) async {
    final delivered = testOrder(
      id: '7',
      statuses: [ShipmentStatus.delivered, ShipmentStatus.assembled],
    );
    await tester.pumpWidget(
      await buildTestApp(user: testUser, orders: [delivered]),
    );
    await tester.pumpAndSettle();

    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();
    expect(find.text('Заказ №7'), findsOneWidget);
    expect(find.text('Оплачен'), findsOneWidget);
    expect(find.text('Вручено 1 из 2 отправлений'), findsOneWidget);

    await tester.tap(find.text('Заказ №7'));
    await tester.pumpAndSettle();

    expect(find.text('Отправление 7-1'), findsOneWidget);
    expect(find.text('РЦ Алматы'), findsWidgets);
    expect(find.byType(ShipmentTimeline), findsWidgets);
    // Оплаченный заказ — кнопки оплаты нет.
    expect(find.text('Оплатить заказ'), findsNothing);
  });

  testWidgets('неоплаченный заказ: «Оплатить» → карта → назад к заказу, '
      'корзина не очищена', (tester) async {
    final payments = _MockPayments();
    when(() => payments.payByCard(any(), any()))
        .thenAnswer((_) async => const Success(PaymentStatus.paid));
    final orders = MockOrderRepo();
    when(() => orders.getOrder('12')).thenAnswer((_) async => Success(unpaid));
    final getIt = GetIt.instance;
    if (getIt.isRegistered<CardPaymentCubit>()) {
      getIt.unregister<CardPaymentCubit>();
    }
    getIt.registerFactory<CardPaymentCubit>(
      () => CardPaymentCubit(
        GetOrder(orders),
        PayByCard(payments),
        NotifyPaymentSucceeded(notificationsSink()),
        const Clock(),
      ),
    );

    await tester.pumpWidget(
      await buildTestApp(
        user: testUser,
        orders: [unpaid],
        cartItems: const [_inCart],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();
    expect(find.text('Ожидает оплаты'), findsOneWidget);
    await tester.tap(find.text('Заказ №12'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Оплатить заказ'));
    await tester.pumpAndSettle();
    expect(find.text('Оплата картой'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '4242424242424242');
    await tester.enterText(find.byType(TextField).at(1), '1230');
    await tester.enterText(find.byType(TextField).at(2), '123');
    await tester.tap(find.textContaining('Оплатить'));
    await tester.pumpAndSettle();

    // Вернулись к заказу, а не на «Заказ оформлен».
    expect(find.text('Отправление 12-1'), findsOneWidget);
    expect(find.text('Заказ оформлен'), findsNothing);
    // В корзине по-прежнему 1 товар (бейдж на вкладке).
    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('1')),
      findsOneWidget,
    );
  });
}
