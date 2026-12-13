import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/product_list_source.dart';
import '../entities/products_page.dart';
import '../repositories/product_repository.dart';

/// Страница списка товаров с сервера.
@injectable
class FetchProductsPage {
  const FetchProductsPage(this._repository);

  final ProductRepository _repository;

  Future<Result<Cached<ProductsPage>>> call(
    ProductListSource source, {
    required int page,
  }) => _repository.fetchProductsPage(source, page: page);
}
