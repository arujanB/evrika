import '../../../../core/error/result.dart';
import '../entities/cart.dart';

/// Хранилище корзины. Только читает и сохраняет: правила изменения
/// корзины — в entity [Cart] и use cases. Реализация — в слое data.
abstract interface class CartRepository {
  /// Синхронно: коробка hive уже открыта при старте.
  /// Ничего не сохранено — пустая корзина.
  Result<Cart> getCart();

  Future<Result<void>> saveCart(Cart cart);
}
