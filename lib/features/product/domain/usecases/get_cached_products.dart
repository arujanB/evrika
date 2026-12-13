import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// Первая страница категории из кэша — показать сразу.
@injectable
class GetCachedProducts {
  const GetCachedProducts(this._repository);

  final ProductRepository _repository;

  Future<Result<Cached<List<Product>>?>> call(String categoryId) =>
      _repository.getCachedProducts(categoryId);
}
