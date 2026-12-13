import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/order.dart';

part 'orders_state.freezed.dart';

/// Вкладка «Заказы».
///
/// Что показывать, решает экран: нет данных + [isLoading] → загрузка,
/// нет данных + [failure] → ошибка, иначе список (и баннер, если [isOffline]).
@freezed
abstract class OrdersState with _$OrdersState {
  const factory OrdersState({
    /// Чьи заказы. `null` — ещё не знаем (не вошли).
    int? userId,
    @Default(<Order>[]) List<Order> orders,
    @Default(false) bool isLoading,

    /// Загрузили хотя бы раз (кэш или сеть): пустой список — «нет заказов».
    @Default(false) bool isLoaded,

    /// Ошибка, когда показать нечего. При данных из кэша — `null`.
    Failure? failure,

    /// Последний запрос не дошёл до сервера: на экране кэш.
    @Default(false) bool isOffline,

    /// Когда показанные данные пришли с сервера.
    DateTime? updatedAt,
  }) = _OrdersState;
}
