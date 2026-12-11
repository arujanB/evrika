import 'package:material_ui/material_ui.dart';

import 'app_colors_extension.dart';
import 'app_palette.dart';

/// Светлая и тёмная темы приложения.
abstract final class AppTheme {
  static ThemeData get light => _build(
    brightness: Brightness.light,
    colors: AppColorsExtension.light,
  );

  static ThemeData get dark => _build(
    brightness: Brightness.dark,
    colors: AppColorsExtension.dark,
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppColorsExtension colors,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.brandSeed,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: colorScheme,
      extensions: [colors],
    );
  }
}
