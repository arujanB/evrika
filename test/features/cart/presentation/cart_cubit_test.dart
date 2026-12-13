import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/presentation/cubit/cart_state.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/test_cart.dart';

const _product = Product(
  id: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  dcId: 'dc-astana',
);

const _item = CartItem(
  productId: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  dcId: 'dc-astana',
  quantity: 1,
);

/// Читает нормально, а записать не может (например, диск переполнен).
class _ReadOnlyRepository extends InMemoryCartRepository {
  _ReadOnlyRepository(super.cart);

  @override
  Future<Result<void>> saveCart(Cart cart) async => const Err(CacheFailure());
}

void main() {
  test('load берёт сохранённую корзину', () {
    final cubit = buildTestCartCubit(items: [_item]);
    addTearDown(cubit.close);

    expect(cubit.state.cart.items, [_item]);
  });

  test('add → товар в корзине и в хранилище', () async {
    final repository = InMemoryCartRepository();
    final cubit = buildTestCartCubit(repository: repository);
    addTearDown(cubit.close);

    await cubit.add(_product);
    await cubit.add(_product);

    expect(cubit.state.cart.quantityOf(10001), 2);
    expect(repository.cart.quantityOf(10001), 2);
  });

  test('changeQuantity не даёт больше остатка', () async {
    final cubit = buildTestCartCubit(items: [_item]);
    addTearDown(cubit.close);

    await cubit.changeQuantity(10001, 10);

    expect(cubit.state.cart.quantityOf(10001), 3);
  });

  test('remove убирает товар сразу, ещё до записи', () async {
    final cubit = buildTestCartCubit(items: [_item]);
    addTearDown(cubit.close);

    final Future<void> pending = cubit.remove(10001);
    expect(cubit.state.cart.isEmpty, isTrue);
    await pending;
    expect(cubit.state.cart.isEmpty, isTrue);
  });

  test('remove не сохранился → товар вернулся, есть ошибка', () async {
    final cubit = buildTestCartCubit(
      repository: _ReadOnlyRepository(const Cart(items: [_item])),
    );
    addTearDown(cubit.close);

    await cubit.remove(10001);

    expect(cubit.state.cart.items, [_item]);
    expect(cubit.state.failure, isA<CacheFailure>());
  });

  test('add не сохранился → корзина прежняя, есть ошибка', () async {
    final cubit = buildTestCartCubit(
      repository: _ReadOnlyRepository(const Cart()),
    );
    addTearDown(cubit.close);

    await cubit.add(_product);

    expect(cubit.state, isA<CartState>());
    expect(cubit.state.cart.isEmpty, isTrue);
    expect(cubit.state.failure, isA<CacheFailure>());
  });
}
