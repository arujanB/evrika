import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/content/content_record_dto.dart';
import '../../../../core/network/content/content_remote_data_source.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/storage/cache_codec.dart';
import '../../../../core/storage/cached.dart';
import '../../../../core/utils/clock.dart';
import '../../../product/data/datasources/dummy_json_products_data_source.dart';
import '../../../product/data/mappers/product_mapper.dart';
import '../../../product/data/models/evrika_product_data_dto.dart';
import '../../../product/data/models/product_cache_dto.dart';
import '../../../product/domain/entities/product.dart';
import '../../domain/entities/promo_banner.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';
import '../mappers/banner_mapper.dart';
import '../models/banner_data_dto.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(
    this._content,
    this._dummyJson,
    this._local,
    this._clock,
  );

  final ContentRemoteDataSource _content;
  final DummyJsonProductsDataSource _dummyJson;
  final HomeLocalDataSource _local;
  final Clock _clock;

  /// Категории DummyJSON, из которых берём товары со скидкой.
  /// В каждой меньше [dummyJsonLimit] товаров, поэтому хватает одного запроса.
  static const List<String> dummyJsonSlugs = [
    'smartphones',
    'laptops',
    'mobile-accessories',
  ];
  static const int dummyJsonLimit = 50;

  /// Сколько товаров в «Популярном».
  static const int popularLimit = 10;

  // ---------- Баннеры ----------

  @override
  Future<Result<Cached<List<PromoBanner>>?>> getCachedBanners() =>
      _readCache(() {
        final String? raw = _local.readBanners();
        return raw == null ? null : _decode(raw, _bannersFromJson);
      });

  @override
  Future<Result<Cached<List<PromoBanner>>>> fetchBanners() async {
    final Result<List<BannerDataDto>> result = await _request(() async {
      final List<ContentRecordDto> records = await _orEmptyOn404(
        () => _content.getContent(type: ContentType.banner),
      );
      return [
        for (final r in records)
          // mockapi ищет подстроку — перепроверяем точное совпадение.
          if (r.type == ContentType.banner)
            BannerDataDto.fromJson(r.data).copyWith(id: r.id),
      ];
    });
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(value: final dtos):
        final DateTime now = _clock.now();
        await _writeCache(
          () => _local.writeBanners(
            CacheCodec.encode(now, [for (final d in dtos) d.toJson()]),
          ),
        );
        return Success(Cached(_toBanners(dtos), now));
    }
  }

  static List<PromoBanner> _bannersFromJson(List<Object?> payload) =>
      _toBanners([
        for (final Object? item in payload)
          BannerDataDto.fromJson(item as Map<String, dynamic>),
      ]);

  /// DTO → entity без баннеров без картинки, по возрастанию `order`.
  static List<PromoBanner> _toBanners(List<BannerDataDto> dtos) {
    final List<PromoBanner> result = [
      for (final BannerDataDto d in dtos) ?d.toEntity(),
    ];
    result.sort((a, b) => a.order.compareTo(b.order));
    return result;
  }

  // ---------- «Популярное» ----------

  @override
  Future<Result<Cached<List<Product>>?>> getCachedPopular() => _readCache(() {
    final String? raw = _local.readPopular();
    return raw == null ? null : _decode(raw, _productsFromJson);
  });

  @override
  Future<Result<Cached<List<Product>>>> fetchPopular() async {
    // Все запросы параллельно. Любая ошибка сети — ошибка всего блока:
    // неполный список хуже, чем кэш с баннером «Нет сети».
    final Result<List<List<Product>>> result = await _request(
      () => Future.wait([
        _evrikaProducts(),
        for (final String slug in dummyJsonSlugs) _dummyJsonProducts(slug),
      ]),
    );
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(value: final lists):
        final List<Product> popular = pickPopular([
          for (final list in lists) ...list,
        ]);
        final DateTime now = _clock.now();
        await _writeCache(
          () => _local.writePopular(
            CacheCodec.encode(now, [
              for (final p in popular) p.toCacheDto().toJson(),
            ]),
          ),
        );
        return Success(Cached(popular, now));
    }
  }

  Future<List<Product>> _evrikaProducts() async {
    final List<ContentRecordDto> records = await _orEmptyOn404(
      () => _content.getContent(type: ContentType.product),
    );
    return [
      for (final r in records)
        if (r.type == ContentType.product)
          EvrikaProductDataDto.fromJson(r.data).toEntity(),
    ];
  }

  Future<List<Product>> _dummyJsonProducts(String slug) async {
    try {
      final response = await _dummyJson.getCategoryProducts(
        slug,
        dummyJsonLimit,
        0,
      );
      return [for (final p in response.products) p.toEntity()];
    } on DioException catch (e) {
      // Категорию убрали — просто нет товаров.
      if (e.response?.statusCode == 404) return const [];
      rethrow;
    }
  }

  /// Только со скидкой, по убыванию процента скидки (при равной — по id,
  /// чтобы порядок не прыгал), первые [popularLimit].
  static List<Product> pickPopular(List<Product> products) {
    final List<Product> discounted = [
      for (final p in products)
        if (p.discountPercent != null) p,
    ];
    discounted.sort((a, b) {
      final int byDiscount = (b.discountPercent ?? 0).compareTo(
        a.discountPercent ?? 0,
      );
      return byDiscount != 0 ? byDiscount : a.id.compareTo(b.id);
    });
    return discounted.take(popularLimit).toList();
  }

  static List<Product> _productsFromJson(List<Object?> payload) => [
    for (final Object? item in payload)
      ProductCacheDto.fromJson(item as Map<String, dynamic>).toEntity(),
  ];

  // ---------- Помощники ----------

  static Cached<List<T>>? _decode<T>(
    String raw,
    List<T> Function(List<Object?> payload) parse,
  ) {
    final decoded = CacheCodec.decode(raw);
    final Object? payload = decoded?.payload;
    if (decoded == null || payload is! List<Object?>) return null;
    return Cached(parse(payload), decoded.savedAt);
  }

  /// Прочитать кэш; ошибка hive или испорченная запись → [CacheFailure].
  Future<Result<T?>> _readCache<T>(T? Function() read) async {
    try {
      return Success(read());
    } catch (e) {
      return Err(CacheFailure(e));
    }
  }

  /// Ошибка записи кэша не страшна: свежие данные уже есть.
  Future<void> _writeCache(Future<void> Function() write) async {
    try {
      await write();
    } catch (_) {}
  }

  /// mockapi отвечает 404, если по фильтру ничего не нашлось.
  static Future<List<ContentRecordDto>> _orEmptyOn404(
    Future<List<ContentRecordDto>> Function() call,
  ) async {
    try {
      return await call();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const [];
      rethrow;
    }
  }

  /// Запрос → [Result]: исключения не выходят из слоя data.
  Future<Result<T>> _request<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ не в ожидаемом формате.
      return Err(ServerFailure(cause: e));
    }
  }
}
