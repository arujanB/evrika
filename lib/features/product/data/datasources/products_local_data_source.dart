import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Кэш товаров в hive. Значения — строки в формате `CacheCodec`:
/// - `list:{categoryId}` — первая страница списка категории;
/// - `item:{id}` — просмотренный товар.
@lazySingleton
class ProductsLocalDataSource {
  const ProductsLocalDataSource(@Named(HiveBoxes.products) this._box);

  final Box<String> _box;

  static const String _listPrefix = 'list:';
  static const String _itemPrefix = 'item:';

  String? readList(String categoryId) => _box.get('$_listPrefix$categoryId');

  Future<void> writeList(String categoryId, String raw) =>
      _box.put('$_listPrefix$categoryId', raw);

  /// Все закэшированные списки — чтобы найти в них товар, который
  /// видели в списке, но ещё не открывали.
  Iterable<String> readAllLists() => _box.keys
      .whereType<String>()
      .where((k) => k.startsWith(_listPrefix))
      .map(_box.get)
      .whereType<String>();

  String? readItem(int id) => _box.get('$_itemPrefix$id');

  Future<void> writeItem(int id, String raw) =>
      _box.put('$_itemPrefix$id', raw);
}
