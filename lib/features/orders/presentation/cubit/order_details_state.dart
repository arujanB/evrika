import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/order.dart';

part 'order_details_state.freezed.dart';

/// Экран заказа. Логика показа — как у списка: нет [order] + [isLoading]
/// → загрузка, нет [order] + [failure] → ошибка, иначе заказ.
@freezed
abstract class OrderDetailsState with _$OrderDetailsState {
  const factory OrderDetailsState({
    String? orderId,
    Order? order,
    @Default(false) bool isLoading,

    /// Ошибка, когда показать нечего. При заказе из кэша — `null`.
    Failure? failure,

    /// Последний запрос не дошёл до сервера: на экране кэш.
    @Default(false) bool isOffline,
    DateTime? updatedAt,
  }) = _OrderDetailsState;
}
