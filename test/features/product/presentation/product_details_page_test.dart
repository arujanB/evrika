import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:evrika_shop/features/product/domain/repositories/product_repository.dart';
import 'package:evrika_shop/features/product/domain/usecases/fetch_product.dart';
import 'package:evrika_shop/features/product/domain/usecases/get_cached_product.dart';
import 'package:evrika_shop/features/product/presentation/cubit/product_details_cubit.dart';
import 'package:evrika_shop/features/product/presentation/pages/product_details_page.dart';
import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show FilledButton, Icons;
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_cart.dart';
import '../../../helpers/test_catalog.dart';
import '../../../ui_kit/test_app.dart';

class _MockRepository extends Mock implements ProductRepository {}

const _nbsp = ' ';

/// Без фото: в тестах `cached_network_image` не может обратиться к диску.
const _product = Product(
  id: 10001,
  title: 'LG OLED55C4',
  description: 'OLED-телевизор 55"',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  dcId: 'dc-astana',
  specs: [
    ProductSpec(key: 'brand', value: 'LG'),
    ProductSpec(key: 'diagonal', value: '55"'),
    ProductSpec(key: 'newKey', value: 'x'),
  ],
);

Future<CartCubit> _pump(WidgetTester tester, Product product) async {
  // Экран телефона: при стандартных 800×600 квадратная галерея
  // заняла бы всю высоту, и ListView не построил бы блок под ней.
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repository = _MockRepository();
  when(() => repository.getCachedProduct(any()))
      .thenAnswer((_) async => const Success(null));
  when(
    () => repository.fetchProduct(any()),
  ).thenAnswer((_) async => Success(Cached(product, DateTime(2026, 12, 13))));
  final cubit = ProductDetailsCubit(
    GetCachedProduct(repository),
    FetchProduct(repository),
    testWatchNetworkStatus(),
  );
  addTearDown(cubit.close);
  final cart = buildTestCartCubit();
  addTearDown(cart.close);
  await tester.pumpWidget(
    wrapWithApp(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: cubit..load(product.id)),
          BlocProvider.value(value: cart),
        ],
        child: const ProductDetailsPage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return cart;
}

void main() {
  testWidgets('название, цены, скидка, наличие, характеристики', (
    tester,
  ) async {
    await _pump(tester, _product);

    expect(find.text('LG OLED55C4'), findsOneWidget);
    expect(find.text('649${_nbsp}990 ₸'), findsOneWidget);
    expect(find.text('799${_nbsp}990 ₸'), findsOneWidget);
    expect(find.text('−19%'), findsOneWidget);
    expect(find.text('Осталось 3 шт.'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('newKey'), 200);
    expect(find.text('Бренд'), findsOneWidget);
    expect(find.text('Диагональ'), findsOneWidget);
    // Неизвестный ключ показываем как есть.
    expect(find.text('newKey'), findsOneWidget);
  });

  testWidgets('нет в наличии', (tester) async {
    await _pump(tester, _product.copyWith(stock: 0));

    expect(find.text('Нет в наличии'), findsOneWidget);
  });

  testWidgets('много на складе — «В наличии»', (tester) async {
    await _pump(tester, _product.copyWith(stock: 50, oldPrice: null));

    expect(find.text('В наличии'), findsOneWidget);
    expect(find.textContaining('−'), findsNothing);
  });

  group('корзина', () {
    testWidgets('«В корзину» → счётчик, «−» на единице → снова кнопка', (
      tester,
    ) async {
      final cart = await _pump(tester, _product);

      await tester.tap(find.text('В корзину'));
      await tester.pumpAndSettle();

      expect(cart.state.cart.quantityOf(_product.id), 1);
      expect(find.text('В корзину'), findsNothing);
      expect(find.text('В корзине'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.remove));
      await tester.pumpAndSettle();

      expect(cart.state.cart.isEmpty, isTrue);
      expect(find.text('В корзину'), findsOneWidget);
    });

    testWidgets('«+» не больше остатка', (tester) async {
      final cart = await _pump(tester, _product);

      await tester.tap(find.text('В корзину'));
      await tester.pumpAndSettle();
      for (var i = 0; i < 5; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pumpAndSettle();
      }

      expect(cart.state.cart.quantityOf(_product.id), 3);
      expect(find.text('Больше нет на складе'), findsOneWidget);
    });

    testWidgets('нет в наличии — кнопка неактивна', (tester) async {
      final cart = await _pump(tester, _product.copyWith(stock: 0));

      await tester.tap(find.widgetWithText(FilledButton, 'В корзину'));
      await tester.pumpAndSettle();

      expect(cart.state.cart.isEmpty, isTrue);
    });
  });
}
