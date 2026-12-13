import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:evrika_shop/features/product/domain/entities/product_list_source.dart';
import 'package:evrika_shop/features/product/domain/entities/products_page.dart';
import 'package:evrika_shop/features/product/domain/repositories/product_repository.dart';
import 'package:evrika_shop/features/product/domain/usecases/fetch_product.dart';
import 'package:evrika_shop/features/product/domain/usecases/fetch_products_page.dart';
import 'package:evrika_shop/features/product/domain/usecases/get_cached_product.dart';
import 'package:evrika_shop/features/product/domain/usecases/get_cached_products.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements ProductRepository {}

const _product = Product(
  id: 1,
  title: 'P',
  price: 100,
  stock: 1,
  dcId: 'dc-almaty',
);
const _source = ProductListSource.evrika(categoryId: 'tv');
final _time = DateTime(2026, 12, 13);

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('GetCachedProducts → кэш категории', () async {
    final cached = Cached([_product], _time);
    when(
      () => repository.getCachedProducts('tv'),
    ).thenAnswer((_) async => Success(cached));

    final result = await GetCachedProducts(repository)('tv');

    expect((result as Success).value, same(cached));
  });

  test('FetchProductsPage передаёт источник и номер страницы', () async {
    final page = Cached(
      const ProductsPage(items: [_product], hasMore: true),
      _time,
    );
    when(
      () => repository.fetchProductsPage(_source, page: 2),
    ).thenAnswer((_) async => Success(page));

    final result = await FetchProductsPage(repository)(_source, page: 2);

    expect((result as Success).value, same(page));
  });

  test('GetCachedProduct → кэш товара', () async {
    when(
      () => repository.getCachedProduct(1),
    ).thenAnswer((_) async => const Success(null));

    final result = await GetCachedProduct(repository)(1);

    expect((result as Success).value, isNull);
  });

  test('FetchProduct пробрасывает ошибку', () async {
    when(
      () => repository.fetchProduct(1),
    ).thenAnswer((_) async => const Err(NetworkFailure()));

    final result = await FetchProduct(repository)(1);

    expect((result as Err).failure, isA<NetworkFailure>());
  });

  test('Product.discountPercent', () {
    expect(_product.discountPercent, isNull);
    expect(_product.copyWith(oldPrice: 125).discountPercent, 20);
  });
}
