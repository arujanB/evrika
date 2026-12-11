import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/app_language.dart';
import '../../domain/entities/app_theme_mode.dart';
import '../../domain/usecases/get_settings.dart';
import '../../domain/usecases/save_language.dart';
import '../../domain/usecases/save_theme_mode.dart';
import 'settings_state.dart';

/// Тема и язык всего приложения. Живёт над MaterialApp.
@injectable
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._getSettings, this._saveThemeMode, this._saveLanguage)
    : super(const SettingsState());

  final GetSettings _getSettings;
  final SaveThemeMode _saveThemeMode;
  final SaveLanguage _saveLanguage;

  /// Синхронно, чтобы вызвать до runApp и не «мигать» темой на старте.
  void load() {
    switch (_getSettings()) {
      case Success(:final value):
        emit(
          SettingsState(themeMode: value.themeMode, language: value.language),
        );
      case Err():
        // Не прочитали — остаёмся на значениях по умолчанию.
        break;
    }
  }

  /// Сначала меняем UI, потом сохраняем: переключение мгновенное.
  /// Если сохранить не удалось, выбор действует до перезапуска.
  Future<void> changeThemeMode(AppThemeMode mode) async {
    if (mode == state.themeMode) return;
    emit(state.copyWith(themeMode: mode));
    await _saveThemeMode(mode);
  }

  Future<void> changeLanguage(AppLanguage language) async {
    if (language == state.language) return;
    emit(state.copyWith(language: language));
    await _saveLanguage(language);
  }
}
