import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:evrika_shop/features/product/domain/repositories/product_repository.dart';
import 'package:evrika_shop/features/product/domain/usecases/fetch_product.dart';
import 'package:evrika_shop/features/product/domain/usecases/get_cached_product.dart';
import 'package:evrika_shop/features/product/presentation/cubit/product_details_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';

class _MockRepository extends Mock implements ProductRepository {}

const _cachedProduct = Product(
  id: 10001,
  title: 'LG OLED55C4',
  price: 649990,
  stock: 7,
  dcId: 'dc-astana',
);
final _freshProduct = _cachedProduct.copyWith(stock: 3);
final _old = DateTime(2026, 12, 10);
final _fresh = DateTime(2026, 12, 13);

void main() {
  late _MockRepository repository;
  late StreamController<bool> network;
  late ProductDetailsCubit cubit;

  setUp(() {
    repository = _MockRepository();
    network = StreamController<bool>.broadcast();
    cubit = ProductDetailsCubit(
      GetCachedProduct(repository),
      FetchProduct(repository),
      testWatchNetworkStatus(network.stream),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
  });

  void cache(Product? product) => when(() => repository.getCachedProduct(10001))
      .thenAnswer(
        (_) async => Success(product == null ? null : Cached(product, _old)),
      );

  void server(Result<Cached<Product>> result) =>
      when(() => repository.fetchProduct(10001))
          .thenAnswer((_) async => result);

  test('сначала кэш, потом свежие данные', () async {
    cache(_cachedProduct);
    server(Success(Cached(_freshProduct, _fresh)));
    final seen = <Product?>[];
    final sub = cubit.stream.listen((s) => seen.add(s.product));

    await cubit.load(10001);
    await sub.cancel();

    expect(seen, contains(_cachedProduct));
    expect(cubit.state.product, _freshProduct);
    expect(cubit.state.updatedAt, _fresh);
    expect(cubit.state.isLoading, isFalse);
  });

  test('нет сети, есть кэш → кэш с офлайн-баннером', () async {
    cache(_cachedProduct);
    server(const Err(NetworkFailure()));

    await cubit.load(10001);

    expect(cubit.state.product, _cachedProduct);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.updatedAt, _old);
    expect(cubit.state.failure, isNull);
  });

  test('нет сети и кэша → ошибка; сеть появилась → загрузилось', () async {
    cache(null);
    server(const Err(NetworkFailure()));
    await cubit.load(10001);
    expect(cubit.state.failure, isA<NetworkFailure>());

    server(Success(Cached(_freshProduct, _fresh)));
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.product, _freshProduct);
    expect(cubit.state.failure, isNull);
    expect(cubit.state.isOffline, isFalse);
  });

  test('товара нет → ServerFailure 404', () async {
    cache(null);
    server(const Err(ServerFailure(statusCode: 404)));

    await cubit.load(10001);

    expect(
      cubit.state.failure,
      isA<ServerFailure>().having((f) => f.statusCode, 'status', 404),
    );
  });
}
