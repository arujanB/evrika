import 'package:material_ui/material_ui.dart';

import '../features/settings/domain/entities/app_language.dart';
import '../features/settings/domain/entities/app_theme_mode.dart';

/// Перевод доменных enum во Flutter-типы. Живёт на уровне app,
/// потому что domain про Flutter ничего не знает.
extension AppThemeModeX on AppThemeMode {
  ThemeMode toThemeMode() => switch (this) {
    AppThemeMode.system => ThemeMode.system,
    AppThemeMode.light => ThemeMode.light,
    AppThemeMode.dark => ThemeMode.dark,
  };
}

extension AppLanguageX on AppLanguage {
  Locale toLocale() => Locale(name);
}
