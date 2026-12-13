import 'dart:convert';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:evrika_shop/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocal extends Mock implements CartLocalDataSource {}

const _item = CartItem(
  productId: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  imageUrl: 'https://img/1.png',
  dcId: 'dc-astana',
  quantity: 2,
);

const _itemJson = {
  'productId': 10001,
  'title': 'LG OLED55C4',
  'price': 649990,
  'oldPrice': 799990,
  'stock': 3,
  'imageUrl': 'https://img/1.png',
  'dcId': 'dc-astana',
  'quantity': 2,
};

void main() {
  late _MockLocal local;
  late CartRepositoryImpl repository;

  setUp(() {
    local = _MockLocal();
    repository = CartRepositoryImpl(local);
  });

  group('getCart', () {
    test('ничего не сохранено → пустая корзина', () {
      when(() => local.readItemsJson()).thenReturn(null);

      final result = repository.getCart();

      expect((result as Success<Cart>).value, const Cart());
    });

    test('JSON из hive → entities в том же порядке', () {
      when(() => local.readItemsJson()).thenReturn(
        jsonEncode([
          _itemJson,
          {..._itemJson, 'productId': 1, 'oldPrice': null},
        ]),
      );

      final result = repository.getCart();

      expect((result as Success<Cart>).value.items, [
        _item,
        _item.copyWith(productId: 1, oldPrice: null),
      ]);
    });

    test('битый JSON → CacheFailure', () {
      when(() => local.readItemsJson()).thenReturn('{oops');

      expect((repository.getCart() as Err<Cart>).failure, isA<CacheFailure>());
    });

    test('не массив → CacheFailure', () {
      when(() => local.readItemsJson()).thenReturn('{"a":1}');

      expect((repository.getCart() as Err<Cart>).failure, isA<CacheFailure>());
    });

    test('исключение hive → CacheFailure', () {
      when(() => local.readItemsJson()).thenThrow(Exception('box closed'));

      expect((repository.getCart() as Err<Cart>).failure, isA<CacheFailure>());
    });
  });

  group('saveCart', () {
    test('пишет JSON-массив позиций', () async {
      when(() => local.writeItemsJson(any())).thenAnswer((_) async {});

      final result = await repository.saveCart(const Cart(items: [_item]));

      expect(result, isA<Success<void>>());
      final String written =
          verify(() => local.writeItemsJson(captureAny())).captured.single
              as String;
      expect(jsonDecode(written), [_itemJson]);
    });

    test('сохранили и прочитали — та же корзина', () async {
      String? stored;
      when(() => local.writeItemsJson(any())).thenAnswer((inv) async {
        stored = inv.positionalArguments.single as String;
      });
      when(() => local.readItemsJson()).thenAnswer((_) => stored);
      const cart = Cart(items: [_item]);

      await repository.saveCart(cart);

      expect((repository.getCart() as Success<Cart>).value, cart);
    });

    test('ошибка записи → CacheFailure', () async {
      when(() => local.writeItemsJson(any())).thenThrow(Exception('disk full'));

      final result = await repository.saveCart(const Cart(items: [_item]));

      expect((result as Err<void>).failure, isA<CacheFailure>());
    });
  });
}
