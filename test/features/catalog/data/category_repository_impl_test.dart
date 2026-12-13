import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/content/content_record_dto.dart';
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart';
import 'package:evrika_shop/core/storage/cache_codec.dart';
import 'package:evrika_shop/core/utils/clock.dart';
import 'package:evrika_shop/features/catalog/data/datasources/catalog_local_data_source.dart';
import 'package:evrika_shop/features/catalog/data/repositories/category_repository_impl.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements ContentRemoteDataSource {}

class _MockLocal extends Mock implements CatalogLocalDataSource {}

class _MockClock extends Mock implements Clock {}

final _now = DateTime.utc(2026, 12, 13, 10);

ContentRecordDto _record(String type, Map<String, dynamic> data) =>
    ContentRecordDto(type: type, key: '${data['id']}', data: data);

final _records = [
  _record('category', {'id': 'tv', 'source': 'evrika', 'order': 3}),
  _record('category', {
    'id': 'smartphones',
    'source': 'dummyjson',
    'slug': 'smartphones',
    'order': 1,
  }),
  // Подстрока «category» в другом type — mockapi такое вернёт.
  _record('subcategory', {'id': 'x', 'source': 'evrika', 'order': 0}),
  // Неизвестный источник пропускаем.
  _record('category', {'id': 'y', 'source': 'other', 'order': 2}),
];

const _smartphones = Category(
  id: 'smartphones',
  source: CategorySource.dummyJson,
  slug: 'smartphones',
  order: 1,
);
const _tv = Category(id: 'tv', source: CategorySource.evrika, order: 3);

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late CategoryRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    final clock = _MockClock();
    when(clock.now).thenReturn(_now);
    when(() => local.writeCategories(any())).thenAnswer((_) async {});
    repository = CategoryRepositoryImpl(remote, local, clock);
  });

  group('fetchCategories', () {
    test('точный type, без неизвестных, по order; пишет кэш', () async {
      when(
        () => remote.getContent(type: 'category'),
      ).thenAnswer((_) async => _records);

      final result = await repository.fetchCategories();

      final value = (result as Success).value;
      expect(value.data, [_smartphones, _tv]);
      expect(value.updatedAt, _now);
      final String raw =
          verify(() => local.writeCategories(captureAny())).captured.single
              as String;
      expect(CacheCodec.decode(raw)?.savedAt, _now.toLocal());
    });

    test('нет сети → NetworkFailure, кэш не трогаем', () async {
      when(
        () => remote.getContent(type: 'category'),
      ).thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchCategories();

      expect((result as Err).failure, isA<NetworkFailure>());
      verifyNever(() => local.writeCategories(any()));
    });

    test('404 от mockapi → пустой список', () async {
      when(() => remote.getContent(type: 'category')).thenThrow(
        dioError(DioExceptionType.badResponse, status: 404),
      );

      final result = await repository.fetchCategories();

      expect((result as Success).value.data, isEmpty);
    });

    test('ошибка записи кэша не мешает ответу', () async {
      when(
        () => remote.getContent(type: 'category'),
      ).thenAnswer((_) async => _records);
      when(() => local.writeCategories(any())).thenThrow(Exception('disk'));

      final result = await repository.fetchCategories();

      expect((result as Success).value.data, hasLength(2));
    });
  });

  group('getCachedCategories', () {
    test('кэша нет → null', () async {
      when(local.readCategories).thenReturn(null);

      expect((await repository.getCachedCategories() as Success).value, isNull);
    });

    test('что записали, то и прочитали', () async {
      when(
        () => remote.getContent(type: 'category'),
      ).thenAnswer((_) async => _records);
      await repository.fetchCategories();
      final String raw =
          verify(() => local.writeCategories(captureAny())).captured.single
              as String;
      when(local.readCategories).thenReturn(raw);

      final result = await repository.getCachedCategories();

      final value = (result as Success).value;
      expect(value?.data, [_smartphones, _tv]);
      expect(value?.updatedAt, _now.toLocal());
    });

    test('испорченный JSON → CacheFailure', () async {
      when(local.readCategories).thenReturn('{oops');

      final result = await repository.getCachedCategories();

      expect((result as Err).failure, isA<CacheFailure>());
    });
  });
}
