import 'package:freezed_annotation/freezed_annotation.dart';

import 'product.dart';

part 'products_page.freezed.dart';

/// Товаров на одной странице списка.
const int productsPageSize = 20;

/// Страница списка товаров. [hasMore] — есть ли следующая.
@freezed
abstract class ProductsPage with _$ProductsPage {
  const factory ProductsPage({
    required List<Product> items,
    required bool hasMore,
  }) = _ProductsPage;
}
