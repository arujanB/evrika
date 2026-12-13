import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../../../product/domain/entities/product.dart';
import '../entities/promo_banner.dart';

/// Данные главной (stale-while-revalidate: сначала кэш, потом сеть).
abstract interface class HomeRepository {
  /// Баннеры из кэша. `null` — кэша ещё нет. Сеть не трогает.
  Future<Result<Cached<List<PromoBanner>>?>> getCachedBanners();

  /// Баннеры с сервера по порядку `order`. Заодно обновляет кэш.
  Future<Result<Cached<List<PromoBanner>>>> fetchBanners();

  /// «Популярное» из кэша. `null` — кэша ещё нет.
  Future<Result<Cached<List<Product>>?>> getCachedPopular();

  /// «Популярное» с сервера: товары со скидкой, самая большая — первой.
  /// Заодно обновляет кэш.
  Future<Result<Cached<List<Product>>>> fetchPopular();
}
