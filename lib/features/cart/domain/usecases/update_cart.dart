import '../../../../core/error/result.dart';
import '../entities/cart.dart';
import '../repositories/cart_repository.dart';

/// Общий шаг всех use cases, меняющих корзину:
/// прочитать → изменить через [change] → сохранить → вернуть новую.
extension UpdateCart on CartRepository {
  Future<Result<Cart>> update(Cart Function(Cart cart) change) async {
    switch (getCart()) {
      case Err(:final failure):
        return Err(failure);
      case Success(value: final Cart cart):
        final Cart updated = change(cart);
        return switch (await saveCart(updated)) {
          Success() => Success(updated),
          Err(:final failure) => Err(failure),
        };
    }
  }
}
