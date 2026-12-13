import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/product.dart';

part 'product_details_state.freezed.dart';

/// Карточка товара.
@freezed
abstract class ProductDetailsState with _$ProductDetailsState {
  const factory ProductDetailsState({
    @Default(0) int productId,
    Product? product,
    @Default(false) bool isLoading,

    /// Ошибка, когда показать нечего.
    Failure? failure,
    @Default(false) bool isOffline,
    DateTime? updatedAt,
  }) = _ProductDetailsState;
}
