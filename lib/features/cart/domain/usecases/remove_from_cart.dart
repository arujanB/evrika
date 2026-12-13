import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart.dart';
import '../repositories/cart_repository.dart';
import 'update_cart.dart';

/// Убрать товар из корзины целиком.
@injectable
class RemoveFromCart {
  const RemoveFromCart(this._repository);

  final CartRepository _repository;

  Future<Result<Cart>> call(int productId) =>
      _repository.update((cart) => cart.without(productId));
}
