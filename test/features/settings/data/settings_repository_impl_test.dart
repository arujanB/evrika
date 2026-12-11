import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:evrika_shop/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_settings.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_theme_mode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocal extends Mock implements SettingsLocalDataSource {}

void main() {
  late _MockLocal local;
  late SettingsRepositoryImpl repository;

  setUp(() {
    local = _MockLocal();
    repository = SettingsRepositoryImpl(local);
  });

  group('getSettings', () {
    test('превращает сохранённые строки в enum', () {
      when(() => local.readThemeMode()).thenReturn('dark');
      when(() => local.readLanguage()).thenReturn('kk');

      final result = repository.getSettings();

      expect(
        (result as Success<AppSettings>).value,
        const AppSettings(
          themeMode: AppThemeMode.dark,
          language: AppLanguage.kk,
        ),
      );
    });

    test('пусто или мусор → значения по умолчанию', () {
      when(() => local.readThemeMode()).thenReturn(null);
      when(() => local.readLanguage()).thenReturn('en');

      final result = repository.getSettings();

      expect(
        (result as Success<AppSettings>).value,
        const AppSettings(
          themeMode: AppThemeMode.system,
          language: AppLanguage.ru,
        ),
      );
    });

    test('исключение hive → CacheFailure', () {
      when(() => local.readThemeMode()).thenThrow(Exception('box closed'));

      final result = repository.getSettings();

      expect((result as Err<AppSettings>).failure, isA<CacheFailure>());
    });
  });

  group('save', () {
    test('saveThemeMode пишет имя enum', () async {
      when(() => local.writeThemeMode(any())).thenAnswer((_) async {});

      final result = await repository.saveThemeMode(AppThemeMode.light);

      expect(result, isA<Success<void>>());
      verify(() => local.writeThemeMode('light')).called(1);
    });

    test('saveLanguage пишет имя enum', () async {
      when(() => local.writeLanguage(any())).thenAnswer((_) async {});

      final result = await repository.saveLanguage(AppLanguage.kk);

      expect(result, isA<Success<void>>());
      verify(() => local.writeLanguage('kk')).called(1);
    });

    test('ошибка записи → CacheFailure', () async {
      when(() => local.writeLanguage(any())).thenThrow(Exception('disk'));

      final result = await repository.saveLanguage(AppLanguage.kk);

      expect((result as Err<void>).failure, isA<CacheFailure>());
    });
  });
}
