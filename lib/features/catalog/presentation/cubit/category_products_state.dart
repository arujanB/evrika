import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../product/domain/entities/product.dart';
import '../../domain/entities/category.dart';

part 'category_products_state.freezed.dart';

/// Список товаров категории с пагинацией.
@freezed
abstract class CategoryProductsState with _$CategoryProductsState {
  const factory CategoryProductsState({
    @Default('') String categoryId,

    /// Нужна, чтобы знать источник товаров. `null`, пока не загрузилась.
    Category? category,
    @Default(<Product>[]) List<Product> items,

    /// Грузится первая страница (при первом открытии или обновлении).
    @Default(false) bool isLoading,

    /// Грузится следующая страница — индикатор внизу списка.
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasMore,

    /// Номер следующей страницы (с 0).
    @Default(0) int nextPage,

    /// Ошибка, когда показать нечего.
    Failure? failure,

    /// Не догрузилась следующая страница — внизу «Повторить».
    Failure? loadMoreFailure,
    @Default(false) bool isOffline,
    DateTime? updatedAt,
  }) = _CategoryProductsState;
}
