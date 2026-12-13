import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/category.dart';

part 'categories_state.freezed.dart';

/// Экран категорий.
///
/// Что показывать, решает экран: нет данных + [isLoading] → загрузка,
/// нет данных + [failure] → ошибка, иначе список (и баннер, если [isOffline]).
@freezed
abstract class CategoriesState with _$CategoriesState {
  const factory CategoriesState({
    @Default(<Category>[]) List<Category> categories,
    @Default(false) bool isLoading,

    /// Ошибка, когда показать нечего. При данных из кэша — `null`.
    Failure? failure,

    /// Последний запрос не дошёл до сервера: на экране кэш.
    @Default(false) bool isOffline,

    /// Когда показанные данные пришли с сервера.
    DateTime? updatedAt,
  }) = _CategoriesState;
}
