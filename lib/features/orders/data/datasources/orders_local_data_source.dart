import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Кэш заказов в hive. Значения — строки в формате `CacheCodec`:
/// - `list:{userId}` — список заказов пользователя;
/// - `item:{orderId}` — открытый заказ.
@lazySingleton
class OrdersLocalDataSource {
  const OrdersLocalDataSource(@Named(HiveBoxes.orders) this._box);

  final Box<String> _box;

  static const String _listPrefix = 'list:';
  static const String _itemPrefix = 'item:';

  String? readList(int userId) => _box.get('$_listPrefix$userId');

  Future<void> writeList(int userId, String raw) =>
      _box.put('$_listPrefix$userId', raw);

  /// Все закэшированные списки — чтобы открыть офлайн заказ,
  /// который видели в списке, но ещё не открывали.
  Iterable<String> readAllLists() => _box.keys
      .whereType<String>()
      .where((k) => k.startsWith(_listPrefix))
      .map(_box.get)
      .whereType<String>();

  String? readItem(String orderId) => _box.get('$_itemPrefix$orderId');

  Future<void> writeItem(String orderId, String raw) =>
      _box.put('$_itemPrefix$orderId', raw);
}
