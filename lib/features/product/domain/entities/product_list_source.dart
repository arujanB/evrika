import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_list_source.freezed.dart';

/// Откуда загружать список товаров категории.
///
/// Свой тип в domain товаров, чтобы фича product не зависела от catalog:
/// `Category.listSource` строит его из категории. Общее поле `categoryId`
/// (ключ кэша первой страницы) freezed делает доступным у любого варианта.
@freezed
sealed class ProductListSource with _$ProductListSource {

  /// DummyJSON: `/products/category/{slug}?limit&skip`.
  const factory ProductListSource.dummyJson({
    required String categoryId,
    required String slug,
  }) = DummyJsonListSource;

  /// mockapi: `/content?type=product&key={categoryId}&page&limit`.
  const factory ProductListSource.evrika({required String categoryId}) =
      EvrikaListSource;
}
