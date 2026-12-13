import 'package:evrika_shop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/get_checkout_options.dart';
import 'package:evrika_shop/features/checkout/domain/usecases/place_order.dart';
import 'package:evrika_shop/features/checkout/presentation/cubit/checkout_cubit.dart';
import 'package:evrika_shop/features/notifications/domain/usecases/notify_order_created.dart';
import 'package:evrika_shop/features/checkout/presentation/pages/checkout_page.dart';
import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show TextField;

import '../../../helpers/test_auth.dart';
import '../../../helpers/test_cart.dart';
import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_checkout.dart';
import '../../../helpers/test_notifications.dart';
import '../../../ui_kit/test_app.dart';

const _item = CartItem(
  productId: 1,
  title: 'A',
  price: 1000,
  stock: 5,
  dcId: 'dc-almaty',
  quantity: 2,
);

Future<void> _pump(
  WidgetTester tester, {
  bool online = true,
  bool cash = false,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final AuthCubit auth = await buildTestAuthCubit(user: testUser);
  final CartCubit cart = buildTestCartCubit(items: const [_item]);
  final checkout = CheckoutCubit(
    GetCheckoutOptions(
      mockCheckoutRepository(online: online, cashOnDelivery: cash),
    ),
    PlaceOrder(MockOrderRepository()),
    NotifyOrderCreated(notificationsSink()),
    testWatchNetworkStatus(),
  );
  addTearDown(auth.close);
  addTearDown(cart.close);
  addTearDown(checkout.close);
  await tester.pumpWidget(
    wrapWithApp(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: auth),
          BlocProvider.value(value: cart),
          BlocProvider.value(value: checkout..load()),
        ],
        child: const CheckoutPage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('без сети — понятное сообщение и «Повторить»', (tester) async {
    await _pump(tester, online: false);

    expect(
      find.text(
        'Оформить заказ можно только при подключении к интернету. '
        'Корзина сохранена',
      ),
      findsOneWidget,
    );
    expect(find.text('Повторить'), findsOneWidget);
  });

  testWidgets('самовывоз: магазины, итог; без магазина — ошибка', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('пр. Абая, 44'), findsOneWidget);
    expect(find.text('Алматы · 10:00–21:00'), findsOneWidget);
    expect(find.text('2 000 ₸'), findsOneWidget);

    await tester.tap(find.text('Подтвердить заказ'));
    await tester.pumpAndSettle();

    expect(find.text('Выберите магазин'), findsOneWidget);
  });

  testWidgets('доставка показывает поле адреса', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Доставка'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('пр. Абая, 44'), findsNothing);
  });

  testWidgets('«При получении» — только если включено в конфиге', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text('При получении'), findsNothing);
    expect(find.text('Картой онлайн'), findsOneWidget);
    expect(find.text('По QR-коду'), findsOneWidget);
  });

  testWidgets('«При получении» видно при cashOnDeliveryEnabled', (
    tester,
  ) async {
    await _pump(tester, cash: true);
    expect(find.text('При получении'), findsOneWidget);
  });
}
