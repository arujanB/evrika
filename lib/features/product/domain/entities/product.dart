import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/discount.dart';

part 'product.freezed.dart';

/// Характеристика товара. Подпись UI берёт из ARB по [key]
/// (`diagonal`, `weight`, …), [value] показывается как есть.
@freezed
abstract class ProductSpec with _$ProductSpec {
  const factory ProductSpec({required String key, required String value}) =
      _ProductSpec;
}

/// Товар. Цены — целые тенге.
@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    @Default('') String description,
    String? brand,
    required int price,

    /// Цена до скидки. `null` — скидки нет.
    int? oldPrice,
    required int stock,
    @Default(<String>[]) List<String> images,

    /// Фото для списка. `null` — фото нет, UI покажет заглушку.
    String? thumbnailUrl,

    /// Распределительный центр, с которого товар отгружается.
    required String dcId,
    @Default(<ProductSpec>[]) List<ProductSpec> specs,
  }) = _Product;

  const Product._();

  /// Скидка в процентах или `null`.
  int? get discountPercent => discountPercentFor(price, oldPrice);
}
