import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../domain/usecases/fetch_order.dart';
import '../../domain/usecases/get_cached_order.dart';
import '../../domain/usecases/watch_orders_changes.dart';
import 'order_details_state.dart';

/// Заказ с отправлениями, stale-while-revalidate (как [OrdersCubit]):
/// кэш → сеть (с движением логистики) → офлайн-баннер → само обновление,
/// когда сеть появилась или заказ оплатили.
@injectable
class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(
    this._getCached,
    this._fetch,
    WatchNetworkStatus watchNetworkStatus,
    WatchOrdersChanges watchOrdersChanges,
  ) : super(const OrderDetailsState()) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
    _changes = watchOrdersChanges().listen((_) => refresh());
  }

  final GetCachedOrder _getCached;
  final FetchOrder _fetch;
  late final StreamSubscription<bool> _network;
  late final StreamSubscription<void> _changes;

  Future<void> load(String orderId) async {
    emit(state.copyWith(orderId: orderId, isLoading: true, failure: null));
    if (state.order == null) {
      final cached = await _getCached(orderId);
      if (isClosed) return;
      if (cached case Success(value: final value?)) {
        emit(state.copyWith(order: value.data, updatedAt: value.updatedAt));
      }
    }
    await _revalidate(orderId);
  }

  /// «Повторить» на экране ошибки.
  Future<void> retry() async {
    final String? id = state.orderId;
    if (id != null) await load(id);
  }

  /// Потянули экран вниз (и автообновления).
  Future<void> refresh() async {
    final String? id = state.orderId;
    if (id == null || state.isLoading) return;
    emit(state.copyWith(isLoading: true));
    await _revalidate(id);
  }

  Future<void> _revalidate(String orderId) async {
    final result = await _fetch(orderId);
    if (isClosed) return;
    switch (result) {
      case Success(:final value):
        emit(
          OrderDetailsState(
            orderId: orderId,
            order: value.data,
            updatedAt: value.updatedAt,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            isOffline: failure is NetworkFailure,
            failure: state.order == null ? failure : null,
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
    await _changes.cancel();
    return super.close();
  }
}
