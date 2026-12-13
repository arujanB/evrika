import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:evrika_shop/features/cart/domain/usecases/add_to_cart.dart';
import 'package:evrika_shop/features/cart/domain/usecases/change_cart_quantity.dart';
import 'package:evrika_shop/features/cart/domain/usecases/clear_cart.dart';
import 'package:evrika_shop/features/cart/domain/usecases/get_cart.dart';
import 'package:evrika_shop/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:evrika_shop/features/cart/presentation/cubit/cart_cubit.dart';

/// Корзина в памяти вместо hive. Не мок, а простая подделка (fake):
/// для экранов важно поведение «сохранил → прочитал», а не вызовы.
class InMemoryCartRepository implements CartRepository {
  InMemoryCartRepository([this.cart = const Cart()]);

  Cart cart;

  @override
  Result<Cart> getCart() => Success(cart);

  @override
  Future<Result<void>> saveCart(Cart cart) async {
    this.cart = cart;
    return const Success(null);
  }
}

/// Настоящий [CartCubit] с настоящими use cases поверх [repository]
/// (по умолчанию — пустая корзина в памяти), уже загруженный.
CartCubit buildTestCartCubit({
  List<CartItem> items = const [],
  CartRepository? repository,
}) {
  final CartRepository repo =
      repository ?? InMemoryCartRepository(Cart(items: items));
  return CartCubit(
    GetCart(repo),
    AddToCart(repo),
    ChangeCartQuantity(repo),
    RemoveFromCart(repo),
    ClearCart(repo),
  )..load();
}
