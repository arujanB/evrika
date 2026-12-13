import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart.dart';
import 'package:evrika_shop/features/cart/domain/entities/cart_item.dart';
import 'package:evrika_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:evrika_shop/features/cart/domain/usecases/add_to_cart.dart';
import 'package:evrika_shop/features/cart/domain/usecases/change_cart_quantity.dart';
import 'package:evrika_shop/features/cart/domain/usecases/get_cart.dart';
import 'package:evrika_shop/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements CartRepository {}

const _product = Product(
  id: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  images: ['https://img/1.png', 'https://img/2.png'],
  dcId: 'dc-astana',
);

const _item = CartItem(
  productId: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  oldPrice: 799990,
  stock: 3,
  imageUrl: 'https://img/1.png',
  dcId: 'dc-astana',
  quantity: 1,
);

void main() {
  late _MockRepository repository;

  setUpAll(() => registerFallbackValue(const Cart()));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.saveCart(any()))
        .thenAnswer((_) async => const Success(null));
  });

  void givenCart(Cart cart) =>
      when(() => repository.getCart()).thenReturn(Success(cart));

  Cart savedCart() =>
      verify(() => repository.saveCart(captureAny())).captured.single as Cart;

  test('GetCart отдаёт корзину из репозитория', () {
    givenCart(const Cart(items: [_item]));

    final result = GetCart(repository)();

    expect((result as Success<Cart>).value.items, [_item]);
  });

  group('AddToCart', () {
    test(
      'делает снимок товара (фото — первое из галереи) и сохраняет',
      () async {
        givenCart(const Cart());

        final result = await AddToCart(repository)(_product);

        expect(savedCart().items, [_item]);
        expect((result as Success<Cart>).value.items, [_item]);
      },
    );

    test('уже в корзине → +1', () async {
      givenCart(const Cart(items: [_item]));

      await AddToCart(repository)(_product);

      expect(savedCart().quantityOf(10001), 2);
    });

    test('ошибка чтения → Failure, ничего не сохраняем', () async {
      when(() => repository.getCart()).thenReturn(const Err(CacheFailure()));

      final result = await AddToCart(repository)(_product);

      expect((result as Err<Cart>).failure, isA<CacheFailure>());
      verifyNever(() => repository.saveCart(any()));
    });

    test('ошибка записи → Failure', () async {
      givenCart(const Cart());
      when(() => repository.saveCart(any()))
          .thenAnswer((_) async => const Err(CacheFailure()));

      final result = await AddToCart(repository)(_product);

      expect((result as Err<Cart>).failure, isA<CacheFailure>());
    });
  });

  group('ChangeCartQuantity', () {
    test('сохраняет новое количество, не больше остатка', () async {
      givenCart(const Cart(items: [_item]));

      final result = await ChangeCartQuantity(repository)(10001, 99);

      expect(savedCart().quantityOf(10001), 3);
      expect((result as Success<Cart>).value.quantityOf(10001), 3);
    });

    test('0 → товар убран', () async {
      givenCart(const Cart(items: [_item]));

      await ChangeCartQuantity(repository)(10001, 0);

      expect(savedCart().isEmpty, isTrue);
    });
  });

  test('RemoveFromCart убирает товар', () async {
    givenCart(const Cart(items: [_item]));

    final result = await RemoveFromCart(repository)(10001);

    expect(savedCart().isEmpty, isTrue);
    expect((result as Success<Cart>).value.isEmpty, isTrue);
  });
}
