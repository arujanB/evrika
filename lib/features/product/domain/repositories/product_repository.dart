import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/product.dart';
import '../entities/product_list_source.dart';
import '../entities/products_page.dart';

/// Товары (stale-while-revalidate: сначала кэш, потом сеть).
abstract interface class ProductRepository {
  /// Первая страница списка категории из кэша. `null` — кэша нет.
  Future<Result<Cached<List<Product>>?>> getCachedProducts(String categoryId);

  /// Страница [page] (с 0) списка. Первая страница заодно пишется в кэш.
  Future<Result<Cached<ProductsPage>>> fetchProductsPage(
    ProductListSource source, {
    required int page,
  });

  /// Товар из кэша: просмотренный или из кэшированного списка.
  /// `null` — нигде нет.
  Future<Result<Cached<Product>?>> getCachedProduct(int id);

  /// Товар с сервера, заодно в кэш. Нет такого → `ServerFailure(404)`.
  Future<Result<Cached<Product>>> fetchProduct(int id);
}
