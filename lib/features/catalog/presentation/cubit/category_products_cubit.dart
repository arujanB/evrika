import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../../product/domain/usecases/fetch_products_page.dart';
import '../../../product/domain/usecases/get_cached_products.dart';
import '../../domain/entities/category.dart';
import '../../domain/usecases/get_category.dart';
import 'category_products_state.dart';

/// Товары категории: кэш первой страницы → сеть, затем подгрузка страниц
/// при прокрутке. Без сети — кэш с баннером, пагинация на паузе;
/// сеть появилась — список обновляется сам.
@injectable
class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit(
    this._getCategory,
    this._getCached,
    this._fetchPage,
    WatchNetworkStatus watchNetworkStatus,
  ) : super(const CategoryProductsState(isLoading: true)) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
  }

  final GetCategory _getCategory;
  final GetCachedProducts _getCached;
  final FetchProductsPage _fetchPage;
  late final StreamSubscription<bool> _network;

  /// Растёт при каждой перезагрузке первой страницы. Страница, запрошенная
  /// до перезагрузки, по возвращении уже не нужна — её отбрасываем.
  int _generation = 0;

  /// Первая загрузка и «Повторить» на экране ошибки.
  Future<void> load(String categoryId) async {
    emit(
      CategoryProductsState(
        categoryId: categoryId,
        category: state.category,
        items: state.items,
        updatedAt: state.updatedAt,
        isLoading: true,
      ),
    );
    if (state.items.isEmpty) {
      final cached = await _getCached(categoryId);
      if (isClosed) return;
      if (cached case Success(value: final value?)) {
        emit(state.copyWith(items: value.data, updatedAt: value.updatedAt));
      }
    }
    await _reloadFirstPage();
  }

  /// Потянули список вниз или появилась сеть.
  Future<void> refresh() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failure: null));
    await _reloadFirstPage();
  }

  /// Долистали до конца списка.
  Future<void> loadMore() async {
    final Category? category = state.category;
    if (category == null ||
        !state.hasMore ||
        state.isLoading ||
        state.isLoadingMore ||
        state.loadMoreFailure != null) {
      return;
    }
    final int generation = _generation;
    emit(state.copyWith(isLoadingMore: true));
    final result = await _fetchPage(category.listSource, page: state.nextPage);
    if (isClosed || generation != _generation) return;
    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            items: [...state.items, ...value.data.items],
            hasMore: value.data.hasMore,
            nextPage: state.nextPage + 1,
            isLoadingMore: false,
            isOffline: false,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoadingMore: false,
            loadMoreFailure: failure,
            isOffline: failure is NetworkFailure,
          ),
        );
    }
  }

  /// «Повторить» внизу списка.
  Future<void> retryLoadMore() {
    emit(state.copyWith(loadMoreFailure: null));
    return loadMore();
  }

  Future<void> _reloadFirstPage() async {
    final int generation = ++_generation;
    final Category category;
    if (state.category case final Category known) {
      category = known;
    } else {
      switch (await _getCategory(state.categoryId)) {
        case Err(:final failure):
          if (!isClosed) _fail(failure);
          return;
        case Success(:final value):
          category = value;
      }
    }

    final result = await _fetchPage(category.listSource, page: 0);
    if (isClosed || generation != _generation) return;
    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            category: category,
            items: value.data.items,
            hasMore: value.data.hasMore,
            nextPage: 1,
            isLoading: false,
            isLoadingMore: false,
            failure: null,
            loadMoreFailure: null,
            isOffline: false,
            updatedAt: value.updatedAt,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(category: category));
        _fail(failure);
    }
  }

  void _fail(Failure failure) {
    emit(
      state.copyWith(
        isLoading: false,
        // На кэше дальше не листаем: следующие страницы — только из сети.
        hasMore: false,
        isOffline: failure is NetworkFailure,
        failure: state.items.isEmpty ? failure : null,
      ),
    );
  }

  void _onNetworkChanged(bool online) {
    if (!online || !state.isOffline) return;
    if (state.loadMoreFailure != null && state.failure == null) {
      retryLoadMore();
    } else {
      refresh();
    }
  }

  @override
  Future<void> close() async {
    await _network.cancel();
    return super.close();
  }
}
