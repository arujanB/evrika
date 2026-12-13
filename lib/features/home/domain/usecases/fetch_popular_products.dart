import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../../../product/domain/entities/product.dart';
import '../repositories/home_repository.dart';

/// Свежее «Популярное» с сервера.
@injectable
class FetchPopularProducts {
  const FetchPopularProducts(this._repository);

  final HomeRepository _repository;

  Future<Result<Cached<List<Product>>>> call() => _repository.fetchPopular();
}
