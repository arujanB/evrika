import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_boxes.dart';

/// Низкоуровневый доступ к hive: только строки, без enum и без обработки
/// ошибок. Преобразование и ошибки — забота репозитория.
@lazySingleton
class SettingsLocalDataSource {
  const SettingsLocalDataSource(@Named(HiveBoxes.settings) this._box);

  final Box<String> _box;

  static const String _themeModeKey = 'themeMode';
  static const String _languageKey = 'language';

  String? readThemeMode() => _box.get(_themeModeKey);

  String? readLanguage() => _box.get(_languageKey);

  Future<void> writeThemeMode(String value) => _box.put(_themeModeKey, value);

  Future<void> writeLanguage(String value) => _box.put(_languageKey, value);
}
