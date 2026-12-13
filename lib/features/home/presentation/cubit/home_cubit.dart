import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../../../core/storage/cached.dart';
import '../../../product/domain/entities/product.dart';
import '../../domain/entities/promo_banner.dart';
import '../../domain/usecases/fetch_banners.dart';
import '../../domain/usecases/fetch_popular_products.dart';
import '../../domain/usecases/get_cached_banners.dart';
import '../../domain/usecases/get_cached_popular_products.dart';
import 'home_state.dart';

/// Главная, stale-while-revalidate:
/// 1. кэш баннеров и «Популярного» — сразу на экран;
/// 2. сеть (оба запроса параллельно) — обновляем экран и кэш;
/// 3. нет сети — остаёмся на кэше с баннером, а когда сеть появится,
///    обновляемся сами.
@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(
    this._getCachedBanners,
    this._fetchBanners,
    this._getCachedPopular,
    this._fetchPopular,
    WatchNetworkStatus watchNetworkStatus,
  ) : super(const HomeState(isLoading: true)) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
  }

  final GetCachedBanners _getCachedBanners;
  final FetchBanners _fetchBanners;
  final GetCachedPopularProducts _getCachedPopular;
  final FetchPopularProducts _fetchPopular;
  late final StreamSubscription<bool> _network;

  /// Первая загрузка и «Повторить» на экране ошибки.
  Future<void> load() async {
    emit(state.copyWith(isLoading: true, failure: null));
    if (state.isEmpty) {
      final (banners, popular) = await (
        _getCachedBanners(),
        _getCachedPopular(),
      ).wait;
      if (isClosed) return;
      final Cached<List<PromoBanner>>? cachedBanners = _cachedData(banners);
      final Cached<List<Product>>? cachedPopular = _cachedData(popular);
      emit(
        state.copyWith(
          banners: cachedBanners?.data ?? state.banners,
          bannersUpdatedAt: cachedBanners?.updatedAt,
          popular: cachedPopular?.data ?? state.popular,
          popularUpdatedAt: cachedPopular?.updatedAt,
        ),
      );
    }
    await _revalidate();
  }

  /// Потянули экран вниз.
  Future<void> refresh() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true));
    await _revalidate();
  }

  Future<void> _revalidate() async {
    final (banners, popular) = await (_fetchBanners(), _fetchPopular()).wait;
    if (isClosed) return;
    HomeState next = state.copyWith(isLoading: false);
    Failure? failure;
    switch (banners) {
      case Success(:final value):
        next = next.copyWith(
          banners: value.data,
          bannersUpdatedAt: value.updatedAt,
        );
      case Err(failure: final f):
        failure = f;
    }
    switch (popular) {
      case Success(:final value):
        next = next.copyWith(
          popular: value.data,
          popularUpdatedAt: value.updatedAt,
        );
      case Err(failure: final f):
        failure ??= f;
    }
    emit(
      next.copyWith(
        isOffline: failure is NetworkFailure,
        // Есть что показать — ошибку на весь экран не выводим.
        failure: next.isEmpty ? failure : null,
      ),
    );
  }

  /// Ошибку чтения кэша не показываем: просто идём в сеть.
  static Cached<List<T>>? _cachedData<T>(Result<Cached<List<T>>?> result) =>
      switch (result) {
        Success(:final value) => value,
        Err() => null,
      };

  void _onNetworkChanged(bool online) {
    if (online && state.isOffline) refresh();
  }

  @override
  Future<void> close() async {
    await _network.cancel();
    return super.close();
  }
}
