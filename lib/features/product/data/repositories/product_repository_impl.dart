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
import '../../domain/entities/product.dart';
import '../../domain/entities/product_list_source.dart';
import '../../domain/entities/products_page.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/dummy_json_products_data_source.dart';
import '../datasources/products_local_data_source.dart';
import '../mappers/product_mapper.dart';
import '../models/evrika_product_data_dto.dart';
import '../models/product_cache_dto.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(
    this._dummyJson,
    this._content,
    this._local,
    this._clock,
  );

  final DummyJsonProductsDataSource _dummyJson;
  final ContentRemoteDataSource _content;
  final ProductsLocalDataSource _local;
  final Clock _clock;

  // ---------- Списки ----------

  @override
  Future<Result<Cached<List<Product>>?>> getCachedProducts(String categoryId) =>
      _readCache(() {
        final String? raw = _local.readList(categoryId);
        return raw == null ? null : _decodeList(raw);
      });

  @override
  Future<Result<Cached<ProductsPage>>> fetchProductsPage(
    ProductListSource source, {
    required int page,
  }) async {
    final Result<ProductsPage> result = await _request(
      () => switch (source) {
        DummyJsonListSource(:final slug) => _dummyJsonPage(slug, page),
        EvrikaListSource(:final categoryId) => _evrikaPage(categoryId, page),
      },
      // Пустая выборка mockapi → 404: это просто конец списка.
      onNotFound: () => const ProductsPage(items: [], hasMore: false),
    );
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        final DateTime now = _clock.now();
        // В кэше только первая страница: её покажем сразу при следующем
        // открытии, остальное догрузится из сети.
        if (page == 0) {
          await _writeCache(
            () => _local.writeList(
              source.categoryId,
              CacheCodec.encode(now, [
                for (final p in value.items) p.toCacheDto().toJson(),
              ]),
            ),
          );
        }
        return Success(Cached(value, now));
    }
  }

  Future<ProductsPage> _dummyJsonPage(String slug, int page) async {
    final int skip = page * productsPageSize;
    final response = await _dummyJson.getCategoryProducts(
      slug,
      productsPageSize,
      skip,
    );
    return ProductsPage(
      items: [for (final p in response.products) p.toEntity()],
      hasMore: response.skip + response.products.length < response.total,
    );
  }

  Future<ProductsPage> _evrikaPage(String categoryId, int page) async {
    final List<ContentRecordDto> records = await _content.getContent(
      type: ContentType.product,
      key: categoryId,
      page: page + 1, // у mockapi страницы с 1
      limit: productsPageSize,
    );
    return ProductsPage(
      items: [
        for (final r in records)
          // mockapi ищет подстроку — перепроверяем точное совпадение.
          if (r.type == ContentType.product && r.key == categoryId)
            EvrikaProductDataDto.fromJson(r.data).toEntity(),
      ],
      // Полная страница — возможно, есть ещё. Считаем по сырому ответу,
      // до фильтра, иначе пагинация остановилась бы раньше времени.
      hasMore: records.length == productsPageSize,
    );
  }

  // ---------- Карточка ----------

  @override
  Future<Result<Cached<Product>?>> getCachedProduct(int id) => _readCache(() {
    final String? raw = _local.readItem(id);
    if (raw != null) {
      final decoded = CacheCodec.decode(raw);
      final Object? payload = decoded?.payload;
      if (decoded != null && payload is Map<String, dynamic>) {
        return Cached(
          ProductCacheDto.fromJson(payload).toEntity(),
          decoded.savedAt,
        );
      }
    }
    // Не открывали, но видели в списке — покажем то, что есть.
    for (final String list in _local.readAllLists()) {
      final Cached<List<Product>>? cached = _decodeList(list);
      if (cached == null) continue;
      for (final Product p in cached.data) {
        if (p.id == id) return Cached(p, cached.updatedAt);
      }
    }
    return null;
  });

  @override
  Future<Result<Cached<Product>>> fetchProduct(int id) async {
    final Result<Product?> result = await _request(
      () => id >= ProductMapping.evrikaIdStart
          ? _evrikaProduct(id)
          : _dummyJson.getProduct(id).then((dto) => dto.toEntity()),
      onNotFound: () => null,
    );
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Success(value: null):
        return const Err(ServerFailure(statusCode: 404));
      case Success(value: final Product product):
        final DateTime now = _clock.now();
        await _writeCache(
          () => _local.writeItem(
            id,
            CacheCodec.encode(now, product.toCacheDto().toJson()),
          ),
        );
        return Success(Cached(product, now));
    }
  }

  /// У mockapi нет фильтра по полю внутри `data`, поэтому берём все свои
  /// товары (их немного) и ищем `productId` на клиенте.
  Future<Product?> _evrikaProduct(int id) async {
    final List<ContentRecordDto> records = await _content.getContent(
      type: ContentType.product,
    );
    for (final r in records) {
      if (r.type != ContentType.product) continue;
      final EvrikaProductDataDto dto = EvrikaProductDataDto.fromJson(r.data);
      if (dto.productId == id) return dto.toEntity();
    }
    return null;
  }

  // ---------- Помощники ----------

  Cached<List<Product>>? _decodeList(String raw) {
    final decoded = CacheCodec.decode(raw);
    final Object? payload = decoded?.payload;
    if (decoded == null || payload is! List<Object?>) return null;
    return Cached([
      for (final Object? item in payload)
        ProductCacheDto.fromJson(item as Map<String, dynamic>).toEntity(),
    ], decoded.savedAt);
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

  /// Запрос → [Result]. На 404 отдаём `onNotFound()`.
  Future<Result<T>> _request<T>(
    Future<T> Function() call, {
    required T Function() onNotFound,
  }) async {
    try {
      return Success(await call());
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return Success(onNotFound());
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ не в ожидаемом формате.
      return Err(ServerFailure(cause: e));
    }
  }
}
