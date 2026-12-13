import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:evrika_shop/features/catalog/domain/repositories/category_repository.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/fetch_categories.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/get_cached_categories.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/get_category.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements CategoryRepository {}

const _tv = Category(id: 'tv', source: CategorySource.evrika, order: 3);
final _time = DateTime(2026, 12, 13);

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('GetCachedCategories отдаёт кэш репозитория', () async {
    final cached = Cached([_tv], _time);
    when(
      repository.getCachedCategories,
    ).thenAnswer((_) async => Success(cached));

    final result = await GetCachedCategories(repository)();

    expect((result as Success).value, same(cached));
  });

  test('FetchCategories отдаёт ответ сети', () async {
    when(
      repository.fetchCategories,
    ).thenAnswer((_) async => const Err(NetworkFailure()));

    final result = await FetchCategories(repository)();

    expect((result as Err).failure, isA<NetworkFailure>());
  });

  group('GetCategory', () {
    test('есть в кэше → без сети', () async {
      when(
        repository.getCachedCategories,
      ).thenAnswer((_) async => Success(Cached([_tv], _time)));

      final result = await GetCategory(repository)('tv');

      expect((result as Success).value, _tv);
      verifyNever(repository.fetchCategories);
    });

    test('нет в кэше → берёт из сети', () async {
      when(
        repository.getCachedCategories,
      ).thenAnswer((_) async => const Success(null));
      when(
        repository.fetchCategories,
      ).thenAnswer((_) async => Success(Cached([_tv], _time)));

      final result = await GetCategory(repository)('tv');

      expect((result as Success).value, _tv);
    });

    test('нет нигде → ServerFailure 404', () async {
      when(
        repository.getCachedCategories,
      ).thenAnswer((_) async => const Success(null));
      when(
        repository.fetchCategories,
      ).thenAnswer((_) async => Success(Cached([_tv], _time)));

      final result = await GetCategory(repository)('laptops');

      expect(
        (result as Err).failure,
        isA<ServerFailure>().having((f) => f.statusCode, 'status', 404),
      );
    });

    test('ошибка сети пробрасывается', () async {
      when(
        repository.getCachedCategories,
      ).thenAnswer((_) async => const Success(null));
      when(
        repository.fetchCategories,
      ).thenAnswer((_) async => const Err(NetworkFailure()));

      final result = await GetCategory(repository)('tv');

      expect((result as Err).failure, isA<NetworkFailure>());
    });
  });
}
