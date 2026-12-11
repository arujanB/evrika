import 'package:material_ui/material_ui.dart';

import 'app_colors_extension.dart';

/// Короткий доступ к своим цветам: `context.appColors.success`.
extension AppThemeContext on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>() ??
      AppColorsExtension.light;
}
