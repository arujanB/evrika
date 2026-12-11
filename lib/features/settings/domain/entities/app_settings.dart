import 'package:freezed_annotation/freezed_annotation.dart';

import 'app_language.dart';
import 'app_theme_mode.dart';

part 'app_settings.freezed.dart';

/// Пользовательские настройки приложения.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    required AppThemeMode themeMode,
    required AppLanguage language,
  }) = _AppSettings;
}
