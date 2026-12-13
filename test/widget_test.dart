import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/auth/presentation/pages/login_page.dart';
import 'package:evrika_shop/features/catalog/presentation/pages/catalog_page.dart';
import 'package:evrika_shop/features/checkout/presentation/pages/checkout_page.dart';
import 'package:evrika_shop/features/home/presentation/pages/home_page.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/test_auth.dart';

void main() {
  testWidgets('на ru видны 5 вкладок, стартуем с главной', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    final bar = find.byType(NavigationBar);
    for (final label in [
      'Главная',
      'Каталог',
      'Корзина',
      'Заказы',
      'Профиль',
    ]) {
      expect(
        find.descendant(of: bar, matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('сохранённый kk применяется на старте', (tester) async {
    await tester.pumpWidget(await buildTestApp(language: AppLanguage.kk));
    await tester.pumpAndSettle();

    expect(find.text('Басты бет'), findsWidgets);
    expect(find.text('Себет'), findsOneWidget);
    expect(find.text('Тапсырыстар'), findsOneWidget);
  });

  testWidgets('тап по «Каталог» открывает каталог', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Каталог'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CatalogPage), findsOneWidget);
  });

  testWidgets('бейдж на вкладке «Корзина» — сумма штук', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(
        cartItems: const [
          CartItem(
            productId: 1,
            title: 'A',
            price: 100,
            stock: 5,
            dcId: 'dc-almaty',
            quantity: 2,
          ),
          CartItem(
            productId: 2,
            title: 'B',
            price: 100,
            stock: 5,
            dcId: 'dc-almaty',
            quantity: 3,
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(NavigationBar), matching: find.text('5')),
      findsOneWidget,
    );
  });

  group('«Оформить заказ»', () {
    const item = CartItem(
      productId: 1,
      title: 'A',
      price: 100,
      stock: 5,
      dcId: 'dc-almaty',
      quantity: 1,
    );

    Future<void> openCartAndCheckout(WidgetTester tester) async {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Корзина'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Оформить заказ'));
      await tester.pumpAndSettle();
    }

    testWidgets('вошедший попадает на оформление', (tester) async {
      await tester.pumpWidget(
        await buildTestApp(user: testUser, cartItems: const [item]),
      );
      await tester.pumpAndSettle();

      await openCartAndCheckout(tester);

      expect(find.byType(CheckoutPage), findsOneWidget);
    });

    testWidgets('гость попадает на вход', (tester) async {
      await tester.pumpWidget(await buildTestApp(cartItems: const [item]));
      await tester.pumpAndSettle();

      await openCartAndCheckout(tester);

      expect(find.byType(LoginPage), findsOneWidget);
    });
  });
}
