import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/watch_network_status.dart';
import '../../domain/usecases/fetch_orders.dart';
import '../../domain/usecases/get_cached_orders.dart';
import '../../domain/usecases/watch_orders_changes.dart';
import 'orders_state.dart';

/// Мои заказы, stale-while-revalidate:
/// 1. кэш — сразу на экран;
/// 2. сеть — обновляем экран и кэш (заодно двигается логистика);
/// 3. нет сети — кэш с баннером; сеть появилась — обновляемся сами.
///
/// Обновляемся сами и когда заказы изменились в приложении
/// (новый заказ, оплата) — см. [WatchOrdersChanges].
@injectable
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(
    this._getCached,
    this._fetch,
    WatchNetworkStatus watchNetworkStatus,
    WatchOrdersChanges watchOrdersChanges,
  ) : super(const OrdersState()) {
    _network = watchNetworkStatus().listen(_onNetworkChanged);
    _changes = watchOrdersChanges().listen((_) => refresh());
  }

  final GetCachedOrders _getCached;
  final FetchOrders _fetch;
  late final StreamSubscription<bool> _network;
  late final StreamSubscription<void> _changes;

  /// Первая загрузка, смена пользователя и «Повторить».
  Future<void> load(int userId) async {
    // Другой пользователь — чужие заказы не показываем ни секунды.
    final OrdersState start = state.userId == userId
        ? state
        : OrdersState(userId: userId);
    emit(start.copyWith(isLoading: true, failure: null));
    if (state.orders.isEmpty) {
      final cached = await _getCached(userId);
      if (isClosed || state.userId != userId) return;
      if (cached case Success(value: final value?)) {
        emit(
          state.copyWith(
            orders: value.data,
            updatedAt: value.updatedAt,
            isLoaded: true,
          ),
        );
      }
    }
    await _revalidate(userId);
  }

  /// «Повторить» на экране ошибки.
  Future<void> retry() async {
    final int? userId = state.userId;
    if (userId != null) await load(userId);
  }

  /// Потянули список вниз (и автообновления).
  Future<void> refresh() async {
    final int? userId = state.userId;
    if (userId == null || state.isLoading) return;
    emit(state.copyWith(isLoading: true));
    await _revalidate(userId);
  }

  /// Вышли из аккаунта — забываем заказы.
  void reset() => emit(const OrdersState());

  Future<void> _revalidate(int userId) async {
    final result = await _fetch(userId);
    // Пока ждали, сменился пользователь — ответ уже не нужен.
    if (isClosed || state.userId != userId) return;
    switch (result) {
      case Success(:final value):
        emit(
          OrdersState(
            userId: userId,
            orders: value.data,
            updatedAt: value.updatedAt,
            isLoaded: true,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            isOffline: failure is NetworkFailure,
            // Есть что показать (кэш) — ошибку на весь экран не выводим.
            failure: state.isLoaded ? null : failure,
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
