import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_settings.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_theme_mode.dart';
import 'package:evrika_shop/features/settings/domain/usecases/get_settings.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_language.dart';
import 'package:evrika_shop/features/settings/domain/usecases/save_theme_mode.dart';
import 'package:evrika_shop/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evrika_shop/features/settings/presentation/cubit/settings_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetSettings extends Mock implements GetSettings {}

class _MockSaveThemeMode extends Mock implements SaveThemeMode {}

class _MockSaveLanguage extends Mock implements SaveLanguage {}

void main() {
  late _MockGetSettings getSettings;
  late _MockSaveThemeMode saveThemeMode;
  late _MockSaveLanguage saveLanguage;
  late SettingsCubit cubit;

  setUpAll(() {
    registerFallbackValue(AppThemeMode.system);
    registerFallbackValue(AppLanguage.ru);
  });

  setUp(() {
    getSettings = _MockGetSettings();
    saveThemeMode = _MockSaveThemeMode();
    saveLanguage = _MockSaveLanguage();
    when(() => saveThemeMode(any()))
        .thenAnswer((_) async => const Success(null));
    when(() => saveLanguage(any()))
        .thenAnswer((_) async => const Success(null));
    cubit = SettingsCubit(getSettings, saveThemeMode, saveLanguage);
  });

  tearDown(() => cubit.close());

  test('начальное состояние: как в системе, русский', () {
    expect(cubit.state, const SettingsState());
  });

  test('load берёт сохранённые настройки', () {
    when(() => getSettings()).thenReturn(
      const Success(
        AppSettings(themeMode: AppThemeMode.dark, language: AppLanguage.kk),
      ),
    );

    cubit.load();

    expect(
      cubit.state,
      const SettingsState(
        themeMode: AppThemeMode.dark,
        language: AppLanguage.kk,
      ),
    );
  });

  test('load при ошибке оставляет значения по умолчанию', () {
    when(() => getSettings()).thenReturn(const Err(CacheFailure()));

    cubit.load();

    expect(cubit.state, const SettingsState());
  });

  test('changeThemeMode меняет состояние и сохраняет', () async {
    await cubit.changeThemeMode(AppThemeMode.dark);

    expect(cubit.state.themeMode, AppThemeMode.dark);
    verify(() => saveThemeMode(AppThemeMode.dark)).called(1);
  });

  test('changeLanguage меняет состояние и сохраняет', () async {
    await cubit.changeLanguage(AppLanguage.kk);

    expect(cubit.state.language, AppLanguage.kk);
    verify(() => saveLanguage(AppLanguage.kk)).called(1);
  });

  test('ошибка сохранения не откатывает выбор', () async {
    when(() => saveThemeMode(any()))
        .thenAnswer((_) async => const Err(CacheFailure()));

    await cubit.changeThemeMode(AppThemeMode.light);

    expect(cubit.state.themeMode, AppThemeMode.light);
  });

  test('тот же выбор повторно не сохраняется', () async {
    await cubit.changeThemeMode(AppThemeMode.system);

    verifyNever(() => saveThemeMode(any()));
  });
}
