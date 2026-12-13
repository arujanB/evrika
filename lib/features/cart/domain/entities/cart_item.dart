import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item.freezed.dart';

/// Позиция корзины: снимок товара на момент добавления и количество.
///
/// Храним снимок, а не только ID: корзина должна открываться без сети,
/// а [dcId] нужен оформлению заказа, чтобы разбить его на отправления.
@freezed
abstract class CartItem with _$CartItem {
  const factory CartItem({
    required int productId,
    required String title,

    /// Цена за штуку, целые тенге.
    required int price,

    /// Цена до скидки. `null` — скидки нет.
    int? oldPrice,

    /// Остаток на складе: больше этого количества положить нельзя.
    required int stock,
    String? imageUrl,
    required String dcId,
    required int quantity,
  }) = _CartItem;

  const CartItem._();

  /// Сколько стоит позиция сейчас.
  int get total => price * quantity;

  /// Сколько стоила бы без скидки.
  int get totalWithoutDiscount => (oldPrice ?? price) * quantity;
}
