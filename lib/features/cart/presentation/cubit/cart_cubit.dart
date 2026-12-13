import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../product/domain/entities/product.dart';
import '../../domain/entities/cart.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/change_cart_quantity.dart';
import '../../domain/usecases/clear_cart.dart';
import '../../domain/usecases/get_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';
import 'cart_state.dart';

/// Корзина на всё приложение: её читают нижняя панель (бейдж),
/// карточка товара и экран корзины. Живёт над MaterialApp.
///
/// Сеть не нужна вовсе: всё хранится в hive.
@lazySingleton
class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._getCart,
    this._addToCart,
    this._changeQuantity,
    this._removeFromCart,
    this._clearCart,
  ) : super(const CartState());

  final GetCart _getCart;
  final AddToCart _addToCart;
  final ChangeCartQuantity _changeQuantity;
  final RemoveFromCart _removeFromCart;
  final ClearCart _clearCart;

  /// Синхронно, до первого кадра: бейдж сразу с верным числом.
  void load() => _apply(_getCart());

  Future<void> add(Product product) async => _apply(await _addToCart(product));

  Future<void> changeQuantity(int productId, int quantity) async =>
      _apply(await _changeQuantity(productId, quantity));

  /// Убираем из состояния сразу, не дожидаясь записи на диск:
  /// смахнутый `Dismissible` обязан исчезнуть из дерева в следующем кадре.
  /// Не удалось сохранить — возвращаем товар и показываем ошибку.
  Future<void> remove(int productId) async {
    final Cart before = state.cart;
    emit(CartState(cart: before.without(productId)));
    switch (await _removeFromCart(productId)) {
      case Success(:final value):
        emit(CartState(cart: value));
      case Err(:final failure):
        emit(CartState(cart: before, failure: failure));
    }
  }

  /// После оформления заказа.
  Future<void> clear() async => _apply(await _clearCart());

  /// Успех — новая корзина без ошибки; ошибка — корзина прежняя.
  void _apply(Result<Cart> result) {
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(CartState(cart: value));
      case Err(:final failure):
        emit(state.copyWith(failure: failure));
    }
  }
}
