import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../../../product/domain/entities/product.dart';
import '../repositories/home_repository.dart';

/// «Популярное» из кэша — показать сразу, пока идёт запрос.
@injectable
class GetCachedPopularProducts {
  const GetCachedPopularProducts(this._repository);

  final HomeRepository _repository;

  Future<Result<Cached<List<Product>>?>> call() =>
      _repository.getCachedPopular();
}
