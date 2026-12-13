import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/content/content_record_dto.dart';
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart';
import 'package:evrika_shop/core/storage/cache_codec.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/home/data/datasources/home_local_data_source.dart';
import 'package:evrika_shop/features/home/data/repositories/home_repository_impl.dart';
import 'package:evrika_shop/features/home/domain/entities/promo_banner.dart';
import 'package:evrika_shop/features/product/data/datasources/dummy_json_products_data_source.dart';
import 'package:evrika_shop/features/product/data/models/dummy_json_product_dto.dart';
import 'package:evrika_shop/features/product/data/models/dummy_json_products_response_dto.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockContent extends Mock implements ContentRemoteDataSource {}

class _MockDummyJson extends Mock implements DummyJsonProductsDataSource {}

class _MockLocal extends Mock implements HomeLocalDataSource {}

class _MockClock extends Mock implements Clock {}

final _now = DateTime.utc(2026, 12, 13, 10);

ContentRecordDto _banner(
  String id,
  Map<String, dynamic> data, {
  String? type,
}) => ContentRecordDto(id: id, type: type ?? 'banner', data: data);

ContentRecordDto _evrika(int id, int price, int? oldPrice) => ContentRecordDto(
  id: '$id',
  type: 'product',
  key: 'tv',
  data: {
    'productId': id,
    'title': 'TV $id',
    'price': price,
    'oldPrice': ?oldPrice,
    'stock': 3,
    'dcId': 'dc-astana',
  },
);

DummyJsonProductsResponseDto _dummy(List<DummyJsonProductDto> products) =>
    DummyJsonProductsResponseDto(products: products, total: products.length);

void main() {
  late _MockContent content;
  late _MockDummyJson dummyJson;
  late _MockLocal local;
  late HomeRepositoryImpl repository;

  setUp(() {
    content = _MockContent();
    dummyJson = _MockDummyJson();
    local = _MockLocal();
    final clock = _MockClock();
    when(clock.now).thenReturn(_now);
    when(() => local.writeBanners(any())).thenAnswer((_) async {});
    when(() => local.writePopular(any())).thenAnswer((_) async {});
    repository = HomeRepositoryImpl(content, dummyJson, local, clock);
  });

  group('fetchBanners', () {
    test('точный type, без картинки пропускаем, по order; пишет кэш', () async {
      when(() => content.getContent(type: 'banner')).thenAnswer(
        (_) async => [
          _banner('2', {
            'imageUrl': 'b.png',
            'link': '/catalog/tv',
            'order': 2,
          }),
          _banner('1', {'imageUrl': 'a.png', 'link': ' ', 'order': 1}),
          _banner('3', {'imageUrl': '', 'order': 0}),
          _banner('4', {'imageUrl': 'x.png'}, type: 'banner_old'),
        ],
      );

      final result = await repository.fetchBanners();

      final value = (result as Success).value;
      expect(value.data, const [
        PromoBanner(id: '1', imageUrl: 'a.png', order: 1),
        PromoBanner(id: '2', imageUrl: 'b.png', link: '/catalog/tv', order: 2),
      ]);
      expect(value.updatedAt, _now);

      // Кэш читается обратно в то же самое, вместе с id.
      final String raw =
          verify(() => local.writeBanners(captureAny())).captured.single
              as String;
      when(local.readBanners).thenReturn(raw);
      final cached = await repository.getCachedBanners();
      expect((cached as Success).value.data, value.data);
      expect(CacheCodec.decode(raw)?.savedAt, _now.toLocal());
    });

    test('404 → пустой список', () async {
      when(() => content.getContent(type: 'banner'))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchBanners();

      expect((result as Success).value.data, isEmpty);
    });

    test('нет сети → NetworkFailure, кэш не трогаем', () async {
      when(() => content.getContent(type: 'banner'))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchBanners();

      expect((result as Err).failure, isA<NetworkFailure>());
      verifyNever(() => local.writeBanners(any()));
    });
  });

  group('getCachedBanners', () {
    test('кэша нет → null', () async {
      when(local.readBanners).thenReturn(null);

      final result = await repository.getCachedBanners();

      expect((result as Success).value, isNull);
    });

    test('испорченная запись → CacheFailure', () async {
      when(local.readBanners).thenReturn('{oops');

      final result = await repository.getCachedBanners();

      expect((result as Err).failure, isA<CacheFailure>());
    });
  });

  group('fetchPopular', () {
    void stubDummyJson(Map<String, List<DummyJsonProductDto>> bySlug) {
      for (final slug in HomeRepositoryImpl.dummyJsonSlugs) {
        when(
          () => dummyJson.getCategoryProducts(
            slug,
            HomeRepositoryImpl.dummyJsonLimit,
            0,
          ),
        ).thenAnswer((_) async => _dummy(bySlug[slug] ?? const []));
      }
    }

    test(
      'свои + DummyJSON, только со скидкой, по убыванию; пишет кэш',
      () async {
        when(() => content.getContent(type: 'product')).thenAnswer(
          (_) async => [
            _evrika(10001, 80000, 100000), // 20 %
            _evrika(10002, 50000, null), // без скидки
          ],
        );
        stubDummyJson({
          'smartphones': [
            const DummyJsonProductDto(
              id: 1,
              category: 'smartphones',
              price: 100,
              discountPercentage: 50,
            ),
          ],
          'laptops': [
            const DummyJsonProductDto(id: 2, category: 'laptops', price: 100),
          ],
        });

        final result = await repository.fetchPopular();

        final List<Product> data = (result as Success).value.data;
        expect(data.map((p) => p.id), [1, 10001]);
        final String raw =
            verify(() => local.writePopular(captureAny())).captured.single
                as String;
        when(local.readPopular).thenReturn(raw);
        final cached = await repository.getCachedPopular();
        expect((cached as Success).value.data, data);
      },
    );

    test('свои товары 404 → только DummyJSON', () async {
      when(() => content.getContent(type: 'product'))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 404));
      stubDummyJson({
        'laptops': [
          const DummyJsonProductDto(
            id: 7,
            category: 'laptops',
            price: 100,
            discountPercentage: 10,
          ),
        ],
      });

      final result = await repository.fetchPopular();

      expect((result as Success).value.data.map((p) => p.id), [7]);
    });

    test('один источник без сети → NetworkFailure, кэш не трогаем', () async {
      when(() => content.getContent(type: 'product'))
          .thenAnswer((_) async => [_evrika(10001, 80000, 100000)]);
      stubDummyJson({});
      when(
        () => dummyJson.getCategoryProducts(
          'laptops',
          HomeRepositoryImpl.dummyJsonLimit,
          0,
        ),
      ).thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchPopular();

      expect((result as Err).failure, isA<NetworkFailure>());
      verifyNever(() => local.writePopular(any()));
    });
  });

  test('pickPopular: не больше popularLimit, равная скидка — по id', () {
    final products = [
      for (var id = 20; id > 0; id--)
        Product(
          id: id,
          title: '$id',
          price: 90,
          oldPrice: 100,
          stock: 1,
          dcId: 'dc',
        ),
    ];

    final picked = HomeRepositoryImpl.pickPopular(products);

    expect(picked.map((p) => p.id), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  });
}
