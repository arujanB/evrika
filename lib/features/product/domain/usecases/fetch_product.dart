import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// Свежий товар с сервера.
@injectable
class FetchProduct {
  const FetchProduct(this._repository);

  final ProductRepository _repository;

  Future<Result<Cached<Product>>> call(int id) =>
      _repository.fetchProduct(id);
}
