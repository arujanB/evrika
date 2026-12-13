import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Корзина в hive: под ключом `items` — JSON-массив `CartItemDto`.
/// Без разбора и обработки ошибок — это забота репозитория.
@lazySingleton
class CartLocalDataSource {
  const CartLocalDataSource(@Named(HiveBoxes.cart) this._box);

  final Box<String> _box;

  static const String _itemsKey = 'items';

  String? readItemsJson() => _box.get(_itemsKey);

  Future<void> writeItemsJson(String json) => _box.put(_itemsKey, json);
}
