import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_settings.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_theme_mode.dart';
import 'package:evrika_shop/features/settings/domain/repositories/settings_repository.dart';
import 'package:evrika_shop/features/settings/domain/usecases/get_settings.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_language.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_theme_mode.dart';
import 'package:evrika_shop/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements SettingsRepository {}

/// Настоящий SettingsCubit с настоящими use cases поверх мок-репозитория
/// (без hive) — для widget-тестов всего приложения.
SettingsCubit buildTestSettingsCubit({
  AppThemeMode themeMode = AppThemeMode.system,
  AppLanguage language = AppLanguage.ru,
}) {
  registerFallbackValue(AppThemeMode.system);
  registerFallbackValue(AppLanguage.ru);

  final repository = _MockRepository();
  when(
    () => repository.getSettings(),
  ).thenReturn(Success(AppSettings(themeMode: themeMode, language: language)));
  when(() => repository.saveThemeMode(any()))
      .thenAnswer((_) async => const Success(null));
  when(() => repository.saveLanguage(any()))
      .thenAnswer((_) async => const Success(null));

  return SettingsCubit(
    GetSettings(repository),
    SaveThemeMode(repository),
    SaveLanguage(repository),
  )..load();
}
