import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/cart.dart';
import '../repositories/cart_repository.dart';

/// Сохранённая корзина.
@injectable
class GetCart {
  const GetCart(this._repository);

  final CartRepository _repository;

  Result<Cart> call() => _repository.getCart();
}
