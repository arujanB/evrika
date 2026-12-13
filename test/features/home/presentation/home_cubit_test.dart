import 'dart:async';

import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/storage/cached.dart';
import 'package:evrika_shop/features/home/domain/entities/promo_banner.dart';
import 'package:evrika_shop/features/home/presentation/cubit/home_cubit.dart';
import 'package:evrika_shop/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/test_catalog.dart';
import '../../../helpers/test_home.dart';

const _b1 = PromoBanner(id: '1', imageUrl: 'a.png', order: 1);
const _b2 = PromoBanner(id: '2', imageUrl: 'b.png', order: 2);
const _phone = Product(
  id: 1,
  title: 'Phone',
  price: 90,
  oldPrice: 100,
  stock: 1,
  dcId: 'dc-almaty',
);
final _old = DateTime(2026, 12, 10);
final _older = DateTime(2026, 12, 9);
final _fresh = DateTime(2026, 12, 13);

void main() {
  late MockHomeRepository repository;
  late StreamController<bool> network;
  late HomeCubit cubit;

  setUp(() {
    repository = MockHomeRepository();
    network = StreamController<bool>.broadcast();
    cubit = buildTestHomeCubit(
      repository,
      watchNetworkStatus: testWatchNetworkStatus(network.stream),
    );
  });

  tearDown(() async {
    await cubit.close();
    await network.close();
  });

  void cache({List<PromoBanner>? banners, List<Product>? popular}) {
    when(repository.getCachedBanners).thenAnswer(
      (_) async => Success(banners == null ? null : Cached(banners, _old)),
    );
    when(repository.getCachedPopular).thenAnswer(
      (_) async => Success(popular == null ? null : Cached(popular, _older)),
    );
  }

  void server({
    required Result<Cached<List<PromoBanner>>> banners,
    required Result<Cached<List<Product>>> popular,
  }) {
    when(repository.fetchBanners).thenAnswer((_) async => banners);
    when(repository.fetchPopular).thenAnswer((_) async => popular);
  }

  test('сначала кэш, потом свежие данные', () async {
    cache(banners: [_b1], popular: [_phone]);
    server(
      banners: Success(Cached([_b1, _b2], _fresh)),
      popular: Success(Cached([_phone], _fresh)),
    );
    final states = <List<PromoBanner>>[];
    final sub = cubit.stream.listen((s) => states.add(s.banners));

    await cubit.load();
    await sub.cancel();

    expect(states, anyElement(equals([_b1])));
    expect(cubit.state.banners, [_b1, _b2]);
    expect(cubit.state.popular, [_phone]);
    expect(cubit.state.isLoading, isFalse);
    expect(cubit.state.isOffline, isFalse);
    expect(cubit.state.updatedAt, _fresh);
  });

  test('нет сети, есть кэш → кэш + офлайн, время — самое старое', () async {
    cache(banners: [_b1], popular: [_phone]);
    server(
      banners: const Err(NetworkFailure()),
      popular: const Err(NetworkFailure()),
    );

    await cubit.load();

    expect(cubit.state.banners, [_b1]);
    expect(cubit.state.popular, [_phone]);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.updatedAt, _older);
    expect(cubit.state.failure, isNull);
  });

  test('один блок пришёл, другой нет → показываем что есть', () async {
    cache();
    server(
      banners: Success(Cached([_b1], _fresh)),
      popular: const Err(NetworkFailure()),
    );

    await cubit.load();

    expect(cubit.state.banners, [_b1]);
    expect(cubit.state.popular, isEmpty);
    expect(cubit.state.isOffline, isTrue);
    expect(cubit.state.failure, isNull);
  });

  test('нет сети и кэша → ошибка', () async {
    cache();
    server(
      banners: const Err(NetworkFailure()),
      popular: const Err(NetworkFailure()),
    );

    await cubit.load();

    expect(cubit.state.isEmpty, isTrue);
    expect(cubit.state.failure, isA<NetworkFailure>());
  });

  test('сеть появилась → обновляется сам', () async {
    cache(banners: [_b1]);
    server(
      banners: const Err(NetworkFailure()),
      popular: const Err(NetworkFailure()),
    );
    await cubit.load();

    server(
      banners: Success(Cached([_b1, _b2], _fresh)),
      popular: Success(Cached([_phone], _fresh)),
    );
    network.add(true);
    await pumpEventQueue();

    expect(cubit.state.banners, [_b1, _b2]);
    expect(cubit.state.popular, [_phone]);
    expect(cubit.state.isOffline, isFalse);
  });

  test('сеть появилась, но мы и так онлайн → лишнего запроса нет', () async {
    cache();
    server(
      banners: Success(Cached([_b1], _fresh)),
      popular: Success(Cached([_phone], _fresh)),
    );
    await cubit.load();

    network.add(true);
    await pumpEventQueue();

    verify(repository.fetchBanners).called(1);
    verify(repository.fetchPopular).called(1);
  });
}
