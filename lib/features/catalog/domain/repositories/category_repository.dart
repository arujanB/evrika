import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/category.dart';

/// Категории каталога (stale-while-revalidate: сначала кэш, потом сеть).
abstract interface class CategoryRepository {
  /// Категории из кэша. `null`, если кэша ещё нет. Сеть не трогает.
  Future<Result<Cached<List<Category>>?>> getCachedCategories();

  /// Категории с сервера, по порядку `order`. Заодно обновляет кэш.
  Future<Result<Cached<List<Category>>>> fetchCategories();
}
