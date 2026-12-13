import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/get_category.dart';
import 'package:evrika_shop/features/catalog/presentation/cubit/category_products_cubit.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:evrika_shop/features/product/domain/entities/product_list_source.dart';
import 'package:evrika_shop/features/product/domain/entities/products_page.dart';
import 'package:evrika_shop/features/product/domain/repositories/product_repository.dart';
import 'package:evrika_shop/features/product/domain/usecases/fetch_products_page.dart';
import 'package:evrika_shop/features/product/domain/usecases/get_cached_products.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';

class _MockProductRepository extends Mock implements ProductRepository {}

const _tv = Category(id: 'tv', source: CategorySource.evrika, order: 3);
const _source = ProductListSource.evrika(categoryId: 'tv');
final _old = DateTime(2026, 12, 10);
final _fresh = DateTime(2026, 12, 13);

Product _p(int id) =>
    Product(id: id, title: 'P$id', price: 100, stock: 1, dcId: 'dc-astana');

Cached<ProductsPage> _page(List<int> ids, {required bool hasMore}) => Cached(
  ProductsPage(items: [for (final id in ids) _p(id)], hasMore: hasMore),
  _fresh,
);

void main() {
  late MockCategoryRepository categories;
  late _MockProductRepository products;
  late StreamController<bool> network;
  late CategoryProductsCubit cubit;

  setUp(() {
    categories = MockCategoryRepository();
    products = _MockProductRepository();
    network = StreamController<bool>.broadcast();
    when(categories.getCachedCategories)
        .thenAnswer((_) async => Success(Cached([_tv], _old)));
    when(() => products.getCachedProducts('tv'))
        .thenAnswer((_) async => const Success(null));
    cubit = CategoryProductsCubit(
      GetCategory(categories),
      GetCachedProducts(products),
      FetchProductsPage(products),
      testWatchNetworkStatus(network.stream),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
  });

  void page(int n, Result<Cached<ProductsPage>> result) =>
      when(() => products.fetchProductsPage(_source, page: n))
          .thenAnswer((_) async => result);

  test('кэш первой страницы, затем сеть', () async {
    when(() => products.getCachedProducts('tv'))
        .thenAnswer((_) async => Success(Cached([_p(1)], _old)));
    page(0, Success(_page([1, 2], hasMore: true)));
    final seen = <int>[];
    final sub = cubit.stream.listen((s) => seen.add(s.items.length));

    await cubit.load('tv');
    await sub.cancel();

    expect(seen, contains(1));
    expect(cubit.state.items.map((p) => p.id), [1, 2]);
    expect(cubit.state.hasMore, isTrue);
    expect(cubit.state.nextPage, 1);
    expect(cubit.state.isLoading, isFalse);
  });

  test('loadMore дописывает следующую страницу', () async {
    page(0, Success(_page([1, 2], hasMore: true)));
    page(1, Success(_page([3], hasMore: false)));
    await cubit.load('tv');

    await cubit.loadMore();

    expect(cubit.state.items.map((p) => p.id), [1, 2, 3]);
    expect(cubit.state.hasMore, isFalse);
    // Больше страниц нет — повторный вызов в сеть не идёт.
    await cubit.loadMore();
    verify(() => products.fetchProductsPage(_source, page: 1)).called(1);
  });

  test('ошибка loadMore → «Повторить» догружает', () async {
    page(0, Success(_page([1], hasMore: true)));
    page(1, const Err(NetworkFailure()));
    await cubit.load('tv');

    await cubit.loadMore();
    expect(cubit.state.loadMoreFailure, isA<NetworkFailure>());
    expect(cubit.state.items, hasLength(1));
    // Пока висит ошибка, прокрутка сама не перезапрашивает.
    await cubit.loadMore();
    verify(() => products.fetchProductsPage(_source, page: 1)).called(1);

    page(1, Success(_page([2], hasMore: false)));
    await cubit.retryLoadMore();

    expect(cubit.state.loadMoreFailure, isNull);
    expect(cubit.state.items.map((p) => p.id), [1, 2]);
  });

  test('нет сети, есть кэш → кэш, офлайн, пагинация на паузе', () async {
    when(() => products.getCachedProducts('tv'))
        .thenAnswer((_) async => Success(Cached([_p(1)], _old)));
    page(0, const Err(NetworkFailure()));

    await cubit.load('tv');

    expect(cubit.state.items, hasLength(1));
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.updatedAt, _old);
    expect(cubit.state.hasMore, isFalse);
    expect(cubit.state.failure, isNull);
  });

  test('сеть появилась → список обновился сам', () async {
    when(() => products.getCachedProducts('tv'))
        .thenAnswer((_) async => Success(Cached([_p(1)], _old)));
    page(0, const Err(NetworkFailure()));
    await cubit.load('tv');

    page(0, Success(_page([1, 2], hasMore: true)));
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.items, hasLength(2));
    expect(cubit.state.isOffline, isFalse);
    expect(cubit.state.hasMore, isTrue);
  });

  test('неизвестная категория → ошибка 404', () async {
    when(() => products.getCachedProducts('nope'))
        .thenAnswer((_) async => const Success(null));
    when(categories.fetchCategories)
        .thenAnswer((_) async => Success(Cached([_tv], _fresh)));

    await cubit.load('nope');

    expect(
      cubit.state.failure,
      isA<ServerFailure>().having((f) => f.statusCode, 'status', 404),
    );
  });
}
