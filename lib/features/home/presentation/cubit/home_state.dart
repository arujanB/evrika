import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../product/domain/entities/product.dart';
import '../../domain/entities/promo_banner.dart';

part 'home_state.freezed.dart';

/// Главная: баннеры и «Популярное».
///
/// Что показывать, решает экран: нет данных + [isLoading] → загрузка,
/// нет данных + [failure] → ошибка, иначе блоки (и баннер, если [isOffline]).
@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(<PromoBanner>[]) List<PromoBanner> banners,
    @Default(<Product>[]) List<Product> popular,
    @Default(false) bool isLoading,

    /// Ошибка, когда показать нечего. При данных из кэша — `null`.
    Failure? failure,

    /// Последний запрос не дошёл до сервера: на экране кэш.
    @Default(false) bool isOffline,

    /// Когда баннеры и «Популярное» пришли с сервера. Блоки грузятся
    /// отдельно, поэтому время у каждого своё.
    DateTime? bannersUpdatedAt,
    DateTime? popularUpdatedAt,
  }) = _HomeState;

  const HomeState._();

  bool get isEmpty => banners.isEmpty && popular.isEmpty;

  /// Для баннера «Нет сети. Обновлено …» — самое старое из двух времён:
  /// честнее показать, насколько устарел хоть один блок.
  DateTime? get updatedAt {
    final DateTime? a = bannersUpdatedAt;
    final DateTime? b = popularUpdatedAt;
    if (a == null) return b;
    if (b == null) return a;
    return a.isBefore(b) ? a : b;
  }
}
