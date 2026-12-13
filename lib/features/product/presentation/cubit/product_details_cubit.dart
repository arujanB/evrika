import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../domain/usecases/fetch_product.dart';
import '../../domain/usecases/get_cached_product.dart';
import 'product_details_state.dart';

/// Карточка товара, stale-while-revalidate: кэш (просмотренный товар или
/// товар из кэша списка) → сеть. Без сети — кэш с баннером; сеть
/// появилась — карточка обновится сама.
@injectable
class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(
    this._getCached,
    this._fetch,
    WatchNetworkStatus watchNetworkStatus,
  ) : super(const ProductDetailsState(isLoading: true)) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
  }

  final GetCachedProduct _getCached;
  final FetchProduct _fetch;
  late final StreamSubscription<bool> _network;

  /// Первая загрузка и «Повторить».
  Future<void> load(int productId) async {
    emit(state.copyWith(productId: productId, isLoading: true, failure: null));
    if (state.product == null) {
      final cached = await _getCached(productId);
      if (isClosed) return;
      if (cached case Success(value: final value?)) {
        emit(state.copyWith(product: value.data, updatedAt: value.updatedAt));
      }
    }
    await _revalidate();
  }

  /// Потянули экран вниз или появилась сеть.
  Future<void> refresh() async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, failure: null));
    await _revalidate();
  }

  Future<void> _revalidate() async {
    final result = await _fetch(state.productId);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(
          ProductDetailsState(
            productId: state.productId,
            product: value.data,
            updatedAt: value.updatedAt,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            isOffline: failure is NetworkFailure,
            failure: state.product == null ? failure : null,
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
