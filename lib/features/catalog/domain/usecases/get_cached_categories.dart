import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

/// Категории из кэша — показать сразу, пока идёт запрос.
@injectable
class GetCachedCategories {
  const GetCachedCategories(this._repository);

  final CategoryRepository _repository;

  Future<Result<Cached<List<Category>>?>> call() =>
      _repository.getCachedCategories();
}
