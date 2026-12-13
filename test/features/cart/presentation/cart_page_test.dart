import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:evrika_shop/features/cart/presentation/pages/cart_page.dart';
import 'package:flutter/widgets.dart' show Offset, Size;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show AlertDialog, Icons;

import '../../../helpers/test_cart.dart';
import '../../../ui_kit/test_app.dart';

const _nbsp = '\u00A0';

/// Без фото: в тестах `cached_network_image` не может обратиться к диску.
const _tv = CartItem(
  productId: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  dcId: 'dc-astana',
  quantity: 1,
);

const _phone = CartItem(
  productId: 1,
  title: 'iPhone 9',
  price: 100000,
  stock: 10,
  dcId: 'dc-almaty',
  quantity: 2,
);

Future<CartCubit> _pump(WidgetTester tester, List<CartItem> items) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final cubit = buildTestCartCubit(items: items);
  addTearDown(cubit.close);
  await tester.pumpWidget(
    wrapWithApp(BlocProvider.value(value: cubit, child: const CartPage())),
  );
  await tester.pumpAndSettle();
  return cubit;
}

/// Смахнуть строку товара [title] влево.
Future<void> _swipeLeft(WidgetTester tester, String title) async {
  await tester.drag(find.text(title), const Offset(-500, 0));
  await tester.pumpAndSettle();
}

void main() {
  group('свайп с подтверждением', () {
    testWidgets('«Отмена» возвращает товар на место', (tester) async {
      final cubit = await _pump(tester, [_tv, _phone]);

      await _swipeLeft(tester, 'LG OLED55C4');

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Удалить товар?'), findsOneWidget);
      expect(
        find.text('«LG OLED55C4» будет удалён из корзины'),
        findsOneWidget,
      );

      await tester.tap(find.text('Отмена'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('LG OLED55C4'), findsOneWidget);
      expect(cubit.state.cart.items, [_tv, _phone]);
    });

    testWidgets('«Удалить» убирает товар', (tester) async {
      final cubit = await _pump(tester, [_tv, _phone]);

      await _swipeLeft(tester, 'LG OLED55C4');
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Удалить'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('LG OLED55C4'), findsNothing);
      expect(find.text('iPhone 9'), findsOneWidget);
      expect(cubit.state.cart.items, [_phone]);
    });

    testWidgets('удалили последний товар → пустая корзина', (tester) async {
      await _pump(tester, [_tv]);

      await _swipeLeft(tester, 'LG OLED55C4');
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Удалить'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Корзина пуста'), findsOneWidget);
    });
  });

  testWidgets('итоги: без скидки, скидка по oldPrice, к оплате', (
    tester,
  ) async {
    await _pump(tester, [_tv, _phone]);

    expect(find.text('Товары, 3 шт.'), findsOneWidget);
    expect(find.text('999${_nbsp}990 ₸'), findsOneWidget);
    expect(find.text('Скидка'), findsOneWidget);
    expect(find.text('−150${_nbsp}000 ₸'), findsOneWidget);
    expect(find.text('849${_nbsp}990 ₸'), findsOneWidget);
    expect(find.text('Оформить заказ'), findsOneWidget);
  });

  testWidgets('без скидок строки «Скидка» нет', (tester) async {
    await _pump(tester, [_phone]);

    expect(find.text('Скидка'), findsNothing);
  });

  testWidgets('«+» упирается в остаток, «−» — в единицу', (tester) async {
    final cubit = await _pump(tester, [_tv]);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
    }
    expect(cubit.state.cart.quantityOf(_tv.productId), 3);
    expect(find.text('Больше нет на складе'), findsOneWidget);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pumpAndSettle();
    }
    expect(cubit.state.cart.quantityOf(_tv.productId), 1);
  });

  testWidgets('пустая корзина — текст и кнопка «В каталог»', (tester) async {
    await _pump(tester, []);

    expect(find.text('Корзина пуста'), findsOneWidget);
    expect(find.text('В каталог'), findsOneWidget);
  });
}
