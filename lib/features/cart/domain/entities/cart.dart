import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart_item.dart';

part 'cart.freezed.dart';

/// Корзина. Неизменяемая: каждый метод `with…` возвращает новую корзину.
///
/// Количество всегда держим в пределах `1..stock`: правило живёт здесь,
/// поэтому его соблюдают все use cases.
@freezed
abstract class Cart with _$Cart {
  const factory Cart({@Default(<CartItem>[]) List<CartItem> items}) = _Cart;

  const Cart._();

  bool get isEmpty => items.isEmpty;

  /// Всего штук: число на бейдже вкладки.
  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);

  /// Сумма без скидок (по `oldPrice`, если он есть).
  int get subtotal =>
      items.fold(0, (sum, item) => sum + item.totalWithoutDiscount);

  /// К оплате.
  int get total => items.fold(0, (sum, item) => sum + item.total);

  /// Сколько сэкономили. `0` — скидок нет.
  int get discount => subtotal - total;

  /// Сколько штук товара в корзине. `0` — товара нет.
  int quantityOf(int productId) {
    for (final CartItem item in items) {
      if (item.productId == productId) return item.quantity;
    }
    return 0;
  }

  /// Добавить [item]. Если товар уже есть — прибавить количество
  /// и обновить снимок (цену и остаток) свежими данными из [item].
  /// Товар, которого нет на складе, не добавляется.
  Cart withAdded(CartItem item) {
    if (item.stock <= 0 || item.quantity <= 0) return this;
    final int current = quantityOf(item.productId);
    if (current == 0) {
      return Cart(
        items: [
          ...items,
          item.copyWith(quantity: _clamp(item.quantity, item.stock)),
        ],
      );
    }
    return _replace(
      item.productId,
      (_) =>
          item.copyWith(quantity: _clamp(current + item.quantity, item.stock)),
    );
  }

  /// Новое количество товара. `0` и меньше — убрать товар,
  /// больше остатка — остаток.
  Cart withQuantity(int productId, int quantity) {
    if (quantity <= 0) return without(productId);
    return _replace(
      productId,
      (item) => item.copyWith(quantity: _clamp(quantity, item.stock)),
    );
  }

  /// Корзина без товара [productId].
  Cart without(int productId) => Cart(
    items: [
      for (final CartItem item in items)
        if (item.productId != productId) item,
    ],
  );

  Cart _replace(int productId, CartItem Function(CartItem item) change) => Cart(
    items: [
      for (final CartItem item in items)
        item.productId == productId ? change(item) : item,
    ],
  );

  static int _clamp(int quantity, int stock) =>
      quantity.clamp(1, stock < 1 ? 1 : stock);
}
