import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

/// Свежие категории с сервера.
@injectable
class FetchCategories {
  const FetchCategories(this._repository);

  final CategoryRepository _repository;

  Future<Result<Cached<List<Category>>>> call() =>
      _repository.fetchCategories();
}
