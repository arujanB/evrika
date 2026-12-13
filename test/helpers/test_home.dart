import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/watch_network_status.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/home/domain/entities/promo_banner.dart';
import 'package:evrika_shop/features/home/domain/repositories/home_repository.dart';
import 'package:evrika_shop/features/home/domain/usecases/fetch_banners.dart';
import 'package:evrika_shop/features/home/domain/usecases/fetch_popular_products.dart';
import 'package:evrika_shop/features/home/domain/usecases/get_cached_banners.dart';
import 'package:evrika_shop/features/home/domain/usecases/get_cached_popular_products.dart';
import 'package:evrika_shop/features/home/presentation/cubit/home_cubit.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

import 'test_catalog.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

/// [HomeCubit] поверх [repository] (сеть по умолчанию не меняется).
HomeCubit buildTestHomeCubit(
  HomeRepository repository, {
  WatchNetworkStatus? watchNetworkStatus,
}) => HomeCubit(
  GetCachedBanners(repository),
  FetchBanners(repository),
  GetCachedPopularProducts(repository),
  FetchPopularProducts(repository),
  watchNetworkStatus ?? testWatchNetworkStatus(),
);

/// Регистрирует в get_it [HomeCubit] для тестов всего приложения:
/// роутер создаёт его для вкладки «Главная».
/// Без данных сервер «недоступен», а кэша нет.
void registerTestHome({List<PromoBanner>? banners, List<Product>? popular}) {
  final repository = MockHomeRepository();
  final DateTime time = DateTime(2026, 12, 13);
  when(repository.getCachedBanners)
      .thenAnswer((_) async => const Success(null));
  when(repository.getCachedPopular)
      .thenAnswer((_) async => const Success(null));
  when(repository.fetchBanners).thenAnswer(
    (_) async => banners == null
        ? const Err(NetworkFailure())
        : Success(Cached(banners, time)),
  );
  when(repository.fetchPopular).thenAnswer(
    (_) async => popular == null
        ? const Err(NetworkFailure())
        : Success(Cached(popular, time)),
  );
  final getIt = GetIt.instance;
  if (getIt.isRegistered<HomeCubit>()) getIt.unregister<HomeCubit>();
  getIt.registerFactory<HomeCubit>(() => buildTestHomeCubit(repository));
}
