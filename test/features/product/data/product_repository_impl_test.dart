import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/content/content_record_dto.dart';
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/product/data/datasources/dummy_json_products_data_source.dart';
import 'package:evrika_shop/features/product/data/datasources/products_local_data_source.dart';
import 'package:evrika_shop/features/product/data/models/dummy_json_product_dto.dart';
import 'package:evrika_shop/features/product/data/models/dummy_json_products_response_dto.dart';
import 'package:evrika_shop/features/product/data/repositories/product_repository_impl.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:evrika_shop/features/product/domain/entities/product_list_source.dart';
import 'package:evrika_shop/features/product/domain/entities/products_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockDummyJson extends Mock implements DummyJsonProductsDataSource {}

class _MockContent extends Mock implements ContentRemoteDataSource {}

class _MockLocal extends Mock implements ProductsLocalDataSource {}

class _MockClock extends Mock implements Clock {}

final _now = DateTime.utc(2026, 12, 13, 10);

const _phones = ProductListSource.dummyJson(
  categoryId: 'smartphones',
  slug: 'smartphones',
);
const _tv = ProductListSource.evrika(categoryId: 'tv');

DummyJsonProductDto _dummy(int id) => DummyJsonProductDto(
  id: id,
  title: 'P$id',
  category: 'smartphones',
  price: 1,
);

ContentRecordDto _evrika(
  int id, {
  String key = 'tv',
  String type = 'product',
}) => ContentRecordDto(
  type: type,
  key: key,
  data: {'productId': id, 'title': 'E$id', 'price': 1000, 'dcId': 'dc-astana'},
);

void main() {
  late _MockDummyJson dummyJson;
  late _MockContent content;
  late _MockLocal local;
  late ProductRepositoryImpl repository;

  /// Что репозиторий записал в hive: ключ → строка.
  late Map<String, String> stored;

  setUp(() {
    dummyJson = _MockDummyJson();
    content = _MockContent();
    local = _MockLocal();
    stored = {};
    final clock = _MockClock();
    when(clock.now).thenReturn(_now);
    when(() => local.writeList(any(), any())).thenAnswer((inv) async {
      stored['list:${inv.positionalArguments[0]}'] =
          inv.positionalArguments[1] as String;
    });
    when(() => local.writeItem(any(), any())).thenAnswer((inv) async {
      stored['item:${inv.positionalArguments[0]}'] =
          inv.positionalArguments[1] as String;
    });
    when(() => local.readList(any()))
        .thenAnswer((inv) => stored['list:${inv.positionalArguments[0]}']);
    when(() => local.readItem(any()))
        .thenAnswer((inv) => stored['item:${inv.positionalArguments[0]}']);
    when(local.readAllLists).thenAnswer(
      (_) => stored.entries
          .where((e) => e.key.startsWith('list:'))
          .map((e) => e.value),
    );
    repository = ProductRepositoryImpl(dummyJson, content, local, clock);
  });

  group('fetchProductsPage: DummyJSON', () {
    test('страница → skip/limit, hasMore по total', () async {
      when(() => dummyJson.getCategoryProducts('smartphones', 20, 20))
          .thenAnswer(
            (_) async => DummyJsonProductsResponseDto(
              products: [for (var i = 21; i <= 40; i++) _dummy(i)],
              total: 45,
              skip: 20,
            ),
          );

      final result = await repository.fetchProductsPage(_phones, page: 1);

      final ProductsPage page =
          (result as Success<Cached<ProductsPage>>).value.data;
      expect(page.items, hasLength(20));
      expect(page.items.first.id, 21);
      expect(page.hasMore, isTrue);
    });

    test('последняя страница → hasMore = false', () async {
      when(() => dummyJson.getCategoryProducts('smartphones', 20, 40))
          .thenAnswer(
            (_) async => DummyJsonProductsResponseDto(
              products: [for (var i = 41; i <= 45; i++) _dummy(i)],
              total: 45,
              skip: 40,
            ),
          );

      final result = await repository.fetchProductsPage(_phones, page: 2);

      expect((result as Success).value.data.hasMore, isFalse);
    });

    test('в кэш пишется только первая страница', () async {
      when(() => dummyJson.getCategoryProducts(any(), any(), any())).thenAnswer(
        (_) async =>
            DummyJsonProductsResponseDto(products: [_dummy(1)], total: 50),
      );

      await repository.fetchProductsPage(_phones, page: 1);
      verifyNever(() => local.writeList(any(), any()));

      await repository.fetchProductsPage(_phones, page: 0);
      final cached = await repository.getCachedProducts('smartphones');
      final value = (cached as Success<Cached<List<Product>>?>).value;
      expect(value?.data.single.id, 1);
      expect(value?.updatedAt, _now.toLocal());
    });

    test('нет сети → NetworkFailure', () async {
      when(() => dummyJson.getCategoryProducts(any(), any(), any()))
          .thenThrow(dioError(DioExceptionType.connectionTimeout));

      final result = await repository.fetchProductsPage(_phones, page: 0);

      expect((result as Err).failure, isA<NetworkFailure>());
    });
  });

  group('fetchProductsPage: mockapi', () {
    test(
      'page с 1, точный фильтр type/key, hasMore по сырому ответу',
      () async {
        when(
          () => content.getContent(
            type: 'product',
            key: 'tv',
            page: 1,
            limit: 20,
          ),
        ).thenAnswer(
          (_) async => [
            _evrika(10001),
            // Подстрока «tv» — чужая категория.
            _evrika(10099, key: 'tv-stands'),
            for (var i = 10002; i < 10020; i++) _evrika(i),
          ],
        );

        final result = await repository.fetchProductsPage(_tv, page: 0);

        final ProductsPage page =
            (result as Success<Cached<ProductsPage>>).value.data;
        expect(page.items, hasLength(19));
        expect(page.items.any((p) => p.id == 10099), isFalse);
        expect(page.hasMore, isTrue);
      },
    );

    test('неполная страница → hasMore = false', () async {
      when(
        () =>
            content.getContent(type: 'product', key: 'tv', page: 2, limit: 20),
      ).thenAnswer((_) async => [_evrika(10021)]);

      final result = await repository.fetchProductsPage(_tv, page: 1);

      expect((result as Success).value.data.hasMore, isFalse);
    });

    test('404 (пустая выборка) → пустая страница', () async {
      when(
        () => content.getContent(
          type: any(named: 'type'),
          key: any(named: 'key'),
          page: any(named: 'page'),
          limit: any(named: 'limit'),
        ),
      ).thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchProductsPage(_tv, page: 3);

      final ProductsPage page =
          (result as Success<Cached<ProductsPage>>).value.data;
      expect(page.items, isEmpty);
      expect(page.hasMore, isFalse);
    });

    test('ответ не того формата → ServerFailure', () async {
      when(
        () =>
            content.getContent(type: 'product', key: 'tv', page: 1, limit: 20),
      ).thenAnswer(
        (_) async => [
          const ContentRecordDto(type: 'product', key: 'tv', data: {'x': 1}),
        ],
      );

      final result = await repository.fetchProductsPage(_tv, page: 0);

      expect((result as Err).failure, isA<ServerFailure>());
    });
  });

  group('fetchProduct', () {
    test('id < 10000 → DummyJSON, пишет в кэш просмотренных', () async {
      when(() => dummyJson.getProduct(5)).thenAnswer((_) async => _dummy(5));

      final result = await repository.fetchProduct(5);

      expect((result as Success<Cached<Product>>).value.data.id, 5);
      verifyNever(() => content.getContent(type: any(named: 'type')));
      final cached = await repository.getCachedProduct(5);
      expect((cached as Success<Cached<Product>?>).value?.data.id, 5);
    });

    test('id ≥ 10000 → mockapi, поиск productId на клиенте', () async {
      when(
        () => content.getContent(type: 'product'),
      ).thenAnswer((_) async => [_evrika(10001), _evrika(10002, key: 'audio')]);

      final result = await repository.fetchProduct(10002);

      expect((result as Success<Cached<Product>>).value.data.title, 'E10002');
      verifyNever(() => dummyJson.getProduct(any()));
    });

    test('нет у mockapi → ServerFailure 404', () async {
      when(() => content.getContent(type: 'product'))
          .thenAnswer((_) async => [_evrika(10001)]);

      final result = await repository.fetchProduct(10005);

      expect(
        (result as Err).failure,
        isA<ServerFailure>().having((f) => f.statusCode, 'status', 404),
      );
    });

    test('404 от DummyJSON → ServerFailure 404', () async {
      when(() => dummyJson.getProduct(999))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchProduct(999);

      expect(
        (result as Err).failure,
        isA<ServerFailure>().having((f) => f.statusCode, 'status', 404),
      );
    });
  });

  group('getCachedProduct', () {
    test('нигде нет → null', () async {
      expect((await repository.getCachedProduct(1) as Success).value, isNull);
    });

    test('не открывали, но есть в кэше списка → из списка', () async {
      when(
        () =>
            content.getContent(type: 'product', key: 'tv', page: 1, limit: 20),
      ).thenAnswer((_) async => [_evrika(10001)]);
      await repository.fetchProductsPage(_tv, page: 0);

      final result = await repository.getCachedProduct(10001);

      expect((result as Success<Cached<Product>?>).value?.data.id, 10001);
    });

    test('испорченная запись → CacheFailure', () async {
      stored['item:1'] = 'not json';

      final result = await repository.getCachedProduct(1);

      expect((result as Err).failure, isA<CacheFailure>());
    });
  });
}
