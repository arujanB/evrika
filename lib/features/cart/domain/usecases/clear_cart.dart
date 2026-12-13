import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart.dart';
import '../repositories/cart_repository.dart';

/// Очистить корзину: после успешного оформления заказа.
@injectable
class ClearCart {
  const ClearCart(this._repository);

  final CartRepository _repository;

  Future<Result<Cart>> call() async =>
      switch (await _repository.saveCart(const Cart())) {
        Success() => const Success(Cart()),
        Err(:final failure) => Err(failure),
      };
}
