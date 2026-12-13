import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../domain/usecases/fetch_categories.dart';
import '../../domain/usecases/get_cached_categories.dart';
import 'categories_state.dart';

/// Категории каталога, stale-while-revalidate:
/// 1. кэш — сразу на экран;
/// 2. сеть — обновляем экран и кэш;
/// 3. нет сети — остаёмся на кэше с баннером, а когда сеть появится,
///    обновляемся сами.
@injectable
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(
    this._getCached,
    this._fetch,
    WatchNetworkStatus watchNetworkStatus,
  ) : super(const CategoriesState(isLoading: true)) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
  }

  final GetCachedCategories _getCached;
  final FetchCategories _fetch;
  late final StreamSubscription<bool> _network;

  /// Первая загрузка и «Повторить» на экране ошибки.
  Future<void> load() async {
    emit(state.copyWith(isLoading: true, failure: null));
    if (state.categories.isEmpty) {
      final cached = await _getCached();
      if (isClosed) return;
      if (cached case Success(value: final value?)) {
        emit(
          state.copyWith(categories: value.data, updatedAt: value.updatedAt),
        );
      }
    }
    await _revalidate();
  }

  /// Потянули список вниз.
  Future<void> refresh() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true));
    await _revalidate();
  }

  Future<void> _revalidate() async {
    final result = await _fetch();
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(
          CategoriesState(categories: value.data, updatedAt: value.updatedAt),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            isOffline: failure is NetworkFailure,
            // Есть что показать (кэш) — ошибку на весь экран не выводим.
            failure: state.categories.isEmpty ? failure : null,
          ),
        );
    }
  }

  void _onNetworkChanged(bool online) {
    if (online && state.isOffline) refresh();
  }

  @override
  Future<void> close() async {
    await _network.cancel();
    return super.close();
  }
}
