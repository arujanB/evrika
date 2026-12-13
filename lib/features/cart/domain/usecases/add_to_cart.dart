import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../product/domain/entities/product.dart';
import '../entities/cart.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';
import 'update_cart.dart';

/// Положить одну штуку [Product] в корзину (или +1, если он уже там).
@injectable
class AddToCart {
  const AddToCart(this._repository);

  final CartRepository _repository;

  Future<Result<Cart>> call(Product product) => _repository.update(
    (cart) => cart.withAdded(
      CartItem(
        productId: product.id,
        title: product.title,
        price: product.price,
        oldPrice: product.oldPrice,
        stock: product.stock,
        imageUrl: product.thumbnailUrl ?? _first(product.images),
        dcId: product.dcId,
        quantity: 1,
      ),
    ),
  );

  static String? _first(List<String> images) =>
      images.isEmpty ? null : images.first;
}
