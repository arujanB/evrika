import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../domain/entities/app_language.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/entities/app_theme_mode.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_local_data_source.dart';

@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._local);

  final SettingsLocalDataSource _local;

  static const AppThemeMode _defaultThemeMode = AppThemeMode.system;
  static const AppLanguage _defaultLanguage = AppLanguage.ru;

  @override
  Result<AppSettings> getSettings() {
    try {
      return Success(
        AppSettings(
          // asNameMap: {'system': AppThemeMode.system, ...}. Пустое или
          // незнакомое значение (например, после переименования) → по умолчанию.
          themeMode:
              AppThemeMode.values.asNameMap()[_local.readThemeMode()] ??
              _defaultThemeMode,
          language:
              AppLanguage.values.asNameMap()[_local.readLanguage()] ??
              _defaultLanguage,
        ),
      );
    } catch (e) {
      // hive бросает и Exception, и Error (HiveError) — ловим всё,
      // наружу отдаём только Failure.
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<void>> saveThemeMode(AppThemeMode mode) =>
      _write(() => _local.writeThemeMode(mode.name));

  @override
  Future<Result<void>> saveLanguage(AppLanguage language) =>
      _write(() => _local.writeLanguage(language.name));

  Future<Result<void>> _write(Future<void> Function() write) async {
    try {
      await write();
      return const Success(null);
    } catch (e) {
      return Err(CacheFailure(e));
    }
  }
}
