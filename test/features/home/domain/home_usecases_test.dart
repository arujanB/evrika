import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/home/domain/entities/promo_banner.dart';
import 'package:evrika_shop/features/home/domain/repositories/home_repository.dart';
import 'package:evrika_shop/features/home/domain/usecases/fetch_banners.dart';
import 'package:evrika_shop/features/home/domain/usecases/fetch_popular_products.dart';
import 'package:evrika_shop/features/home/domain/usecases/get_cached_banners.dart';
import 'package:evrika_shop/features/home/domain/usecases/get_cached_popular_products.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements HomeRepository {}

final _time = DateTime(2026, 12, 13);
const _banner = PromoBanner(id: '1', imageUrl: 'a.png');
const _product = Product(
  id: 1,
  title: 'Phone',
  price: 90,
  oldPrice: 100,
  stock: 1,
  dcId: 'dc-almaty',
);

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('GetCachedBanners отдаёт кэш репозитория', () async {
    final cached = Cached([_banner], _time);
    when(repository.getCachedBanners).thenAnswer((_) async => Success(cached));

    final result = await GetCachedBanners(repository)();

    expect((result as Success).value, same(cached));
  });

  test('FetchBanners отдаёт ответ сети', () async {
    when(repository.fetchBanners)
        .thenAnswer((_) async => const Err(NetworkFailure()));

    final result = await FetchBanners(repository)();

    expect((result as Err).failure, isA<NetworkFailure>());
  });

  test('GetCachedPopularProducts отдаёт кэш репозитория', () async {
    when(repository.getCachedPopular)
        .thenAnswer((_) async => const Success(null));

    final result = await GetCachedPopularProducts(repository)();

    expect((result as Success).value, isNull);
  });

  test('FetchPopularProducts отдаёт ответ сети', () async {
    final fresh = Cached([_product], _time);
    when(repository.fetchPopular).thenAnswer((_) async => Success(fresh));

    final result = await FetchPopularProducts(repository)();

    expect((result as Success).value, same(fresh));
  });
}
