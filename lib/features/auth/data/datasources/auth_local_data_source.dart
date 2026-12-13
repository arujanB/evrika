import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Кэш профиля в hive: JSON-строка `UserDto`. Без разбора и обработки
/// ошибок — это забота репозитория.
@lazySingleton
class AuthLocalDataSource {
  const AuthLocalDataSource(@Named(HiveBoxes.auth) this._box);

  final Box<String> _box;

  static const String _userKey = 'user';

  String? readUserJson() => _box.get(_userKey);

  Future<void> writeUserJson(String json) => _box.put(_userKey, json);

  Future<void> clear() => _box.delete(_userKey);
}
