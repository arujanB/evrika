import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/app_language.dart';
import '../../domain/entities/app_theme_mode.dart';

part 'settings_state.freezed.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(AppThemeMode.system) AppThemeMode themeMode,
    @Default(AppLanguage.ru) AppLanguage language,
  }) = _SettingsState;
}
