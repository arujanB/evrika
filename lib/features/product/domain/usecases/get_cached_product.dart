import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// Товар из кэша — карточка открывается сразу и без сети.
@injectable
class GetCachedProduct {
  const GetCachedProduct(this._repository);

  final ProductRepository _repository;

  Future<Result<Cached<Product>?>> call(int id) =>
      _repository.getCachedProduct(id);
}
