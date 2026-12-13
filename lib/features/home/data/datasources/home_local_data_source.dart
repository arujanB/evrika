import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Кэш главной в hive. Значения — строки в формате `CacheCodec`:
/// - `banners` — баннеры;
/// - `popular` — товары блока «Популярное».
@lazySingleton
class HomeLocalDataSource {
  const HomeLocalDataSource(@Named(HiveBoxes.home) this._box);

  final Box<String> _box;

  static const String _bannersKey = 'banners';
  static const String _popularKey = 'popular';

  String? readBanners() => _box.get(_bannersKey);

  Future<void> writeBanners(String raw) => _box.put(_bannersKey, raw);

  String? readPopular() => _box.get(_popularKey);

  Future<void> writePopular(String raw) => _box.put(_popularKey, raw);
}
