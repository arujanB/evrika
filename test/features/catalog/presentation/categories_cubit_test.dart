import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/fetch_categories.dart';
import 'package:evrika_shop/features/catalog/domain/usecases/get_cached_categories.dart';
import 'package:evrika_shop/features/catalog/presentation/cubit/categories_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';

const _tv = Category(id: 'tv', source: CategorySource.evrika, order: 3);
const _audio = Category(id: 'audio', source: CategorySource.evrika, order: 5);
final _old = DateTime(2026, 12, 10);
final _fresh = DateTime(2026, 12, 13);

void main() {
  late MockCategoryRepository repository;
  late StreamController<bool> network;
  late CategoriesCubit cubit;

  setUp(() {
    repository = MockCategoryRepository();
    network = StreamController<bool>.broadcast();
    cubit = CategoriesCubit(
      GetCachedCategories(repository),
      FetchCategories(repository),
      testWatchNetworkStatus(network.stream),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
  });

  void cache(List<Category>? categories) => when(repository.getCachedCategories)
      .thenAnswer(
        (_) async =>
            Success(categories == null ? null : Cached(categories, _old)),
      );

  void server(Result<Cached<List<Category>>> result) =>
      when(repository.fetchCategories).thenAnswer((_) async => result);

  test('сначала кэш, потом свежие данные', () async {
    cache([_tv]);
    server(Success(Cached([_tv, _audio], _fresh)));
    final states = <List<Category>>[];
    final sub = cubit.stream.listen((s) => states.add(s.categories));

    await cubit.load();
    await sub.cancel();

    expect(states, anyElement(equals([_tv])));
    expect(cubit.state.categories, [_tv, _audio]);
    expect(cubit.state.isLoading, isFalse);
    expect(cubit.state.isOffline, isFalse);
    expect(cubit.state.updatedAt, _fresh);
  });

  test('нет сети, есть кэш → кэш + офлайн, без ошибки', () async {
    cache([_tv]);
    server(const Err(NetworkFailure()));

    await cubit.load();

    expect(cubit.state.categories, [_tv]);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.updatedAt, _old);
    expect(cubit.state.failure, isNull);
  });

  test('нет сети и кэша → ошибка', () async {
    cache(null);
    server(const Err(NetworkFailure()));

    await cubit.load();

    expect(cubit.state.categories, isEmpty);
    expect(cubit.state.failure, isA<NetworkFailure>());
  });

  test('сеть появилась → обновляется сам', () async {
    cache([_tv]);
    server(const Err(NetworkFailure()));
    await cubit.load();

    server(Success(Cached([_tv, _audio], _fresh)));
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.categories, [_tv, _audio]);
    expect(cubit.state.isOffline, isFalse);
  });

  test('сеть появилась, но мы и так онлайн → лишнего запроса нет', () async {
    cache(null);
    server(Success(Cached([_tv], _fresh)));
    await cubit.load();

    network.add(true);
    await pumpEventQueue();

    verify(repository.fetchCategories).called(1);
  });
}
