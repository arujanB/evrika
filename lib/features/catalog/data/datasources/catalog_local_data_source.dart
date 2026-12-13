import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Кэш категорий в hive: одна строка в формате `CacheCodec`.
/// Разбор и обработка ошибок — забота репозитория.
@lazySingleton
class CatalogLocalDataSource {
  const CatalogLocalDataSource(@Named(HiveBoxes.catalog) this._box);

  final Box<String> _box;

  static const String _categoriesKey = 'categories';

  String? readCategories() => _box.get(_categoriesKey);

  Future<void> writeCategories(String raw) => _box.put(_categoriesKey, raw);
}
