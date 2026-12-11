import '../../../../core/error/result.dart';
import '../entities/app_language.dart';
import '../entities/app_settings.dart';
import '../entities/app_theme_mode.dart';

/// Контракт хранилища настроек. Реализация — в слое data.
abstract interface class SettingsRepository {
  /// Синхронно: коробка hive уже открыта при старте.
  Result<AppSettings> getSettings();

  Future<Result<void>> saveThemeMode(AppThemeMode mode);

  Future<Result<void>> saveLanguage(AppLanguage language);
}
