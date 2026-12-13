import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_test/flutter_test.dart';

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
  title: 'iPhone',
  price: 100000,
  stock: 10,
  dcId: 'dc-almaty',
  quantity: 2,
);

void main() {
  group('суммы', () {
    const cart = Cart(items: [_tv, _phone]);

    test('количество, сумма без скидки, скидка, итого', () {
      expect(cart.totalQuantity, 3);
      expect(cart.subtotal, 799990 + 200000);
      expect(cart.total, 649990 + 200000);
      expect(cart.discount, 150000);
    });

    test('пустая корзина — всё по нулям', () {
      const empty = Cart();
      expect(empty.isEmpty, isTrue);
      expect(empty.totalQuantity, 0);
      expect(empty.total, 0);
      expect(empty.discount, 0);
    });

    test('quantityOf', () {
      expect(cart.quantityOf(1), 2);
      expect(cart.quantityOf(999), 0);
    });
  });

  group('withAdded', () {
    test('новый товар добавляется в конец', () {
      final cart = const Cart(items: [_phone]).withAdded(_tv);
      expect(cart.items.map((i) => i.productId), [1, 10001]);
    });

    test('повторное добавление прибавляет количество', () {
      final cart = const Cart(items: [_tv]).withAdded(_tv);
      expect(cart.quantityOf(10001), 2);
      expect(cart.items, hasLength(1));
    });

    test('не больше остатка', () {
      final cart = Cart(items: [_tv.copyWith(quantity: 3)]).withAdded(_tv);
      expect(cart.quantityOf(10001), 3);
    });

    test('снимок обновляется свежими ценой и остатком', () {
      final cart = const Cart(items: [_tv])
          .withAdded(_tv.copyWith(price: 600000, stock: 5));
      expect(cart.items.single.price, 600000);
      expect(cart.items.single.stock, 5);
      expect(cart.quantityOf(10001), 2);
    });

    test('товар без остатка не добавляется', () {
      final cart = const Cart().withAdded(_tv.copyWith(stock: 0));
      expect(cart.isEmpty, isTrue);
    });
  });

  group('withQuantity', () {
    const cart = Cart(items: [_tv, _phone]);

    test('меняет количество', () {
      expect(cart.withQuantity(1, 5).quantityOf(1), 5);
    });

    test('больше остатка → остаток', () {
      expect(cart.withQuantity(10001, 10).quantityOf(10001), 3);
    });

    test('0 → товар убран', () {
      expect(cart.withQuantity(1, 0).items.map((i) => i.productId), [10001]);
    });

    test('незнакомый товар — корзина не меняется', () {
      expect(cart.withQuantity(999, 2), cart);
    });
  });

  test('without убирает товар, порядок остальных сохраняется', () {
    const cart = Cart(items: [_tv, _phone]);
    expect(cart.without(10001).items, [_phone]);
  });
}
