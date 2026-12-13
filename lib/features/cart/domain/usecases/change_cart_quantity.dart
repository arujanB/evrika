import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart.dart';
import '../repositories/cart_repository.dart';
import 'update_cart.dart';

/// Новое количество товара: не больше остатка, `0` — убрать из корзины.
@injectable
class ChangeCartQuantity {
  const ChangeCartQuantity(this._repository);

  final CartRepository _repository;

  Future<Result<Cart>> call(int productId, int quantity) =>
      _repository.update((cart) => cart.withQuantity(productId, quantity));
}
