import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_settings.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_theme_mode.dart';
import 'package:evrika_shop/features/settings/domain/repositories/settings_repository.dart';
import 'package:evrika_shop/features/settings/domain/usecases/get_settings.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_language.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_theme_mode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements SettingsRepository {}

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  test('GetSettings возвращает результат репозитория', () {
    const settings = AppSettings(
      themeMode: AppThemeMode.dark,
      language: AppLanguage.kk,
    );
    when(() => repository.getSettings()).thenReturn(const Success(settings));

    final result = GetSettings(repository)();

    expect((result as Success<AppSettings>).value, settings);
  });

  test('SaveThemeMode передаёт режим в репозиторий', () async {
    when(() => repository.saveThemeMode(AppThemeMode.dark))
        .thenAnswer((_) async => const Success(null));

    await SaveThemeMode(repository)(AppThemeMode.dark);

    verify(() => repository.saveThemeMode(AppThemeMode.dark)).called(1);
  });

  test('SaveLanguage передаёт язык в репозиторий', () async {
    when(() => repository.saveLanguage(AppLanguage.kk))
        .thenAnswer((_) async => const Success(null));

    await SaveLanguage(repository)(AppLanguage.kk);

    verify(() => repository.saveLanguage(AppLanguage.kk)).called(1);
  });
}
