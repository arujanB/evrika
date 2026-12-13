import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../entities/category.dart';
import '../repositories/category_repository.dart';

/// Категория по id — нужна экрану товаров, чтобы знать источник.
///
/// Сначала ищем в кэше (работает офлайн), не нашли — идём в сеть.
/// Нет такой категории → `ServerFailure(statusCode: 404)`.
@injectable
class GetCategory {
  const GetCategory(this._repository);

  final CategoryRepository _repository;

  Future<Result<Category>> call(String id) async {
    final cached = await _repository.getCachedCategories();
    if (cached case Success(value: final value?)) {
      final Category? found = _find(value.data, id);
      if (found != null) return Success(found);
    }
    switch (await _repository.fetchCategories()) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        final Category? found = _find(value.data, id);
        return found == null
            ? const Err(ServerFailure(statusCode: 404))
            : Success(found);
    }
  }

  static Category? _find(List<Category> categories, String id) {
    for (final Category c in categories) {
      if (c.id == id) return c;
    }
    return null;
  }
}
