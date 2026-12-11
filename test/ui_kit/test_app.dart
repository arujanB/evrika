import 'package:evrika_shop/core/l10n/generated/app_localizations.dart';
import 'package:evrika_shop/core/l10n/l10n_delegates.dart';
import 'package:evrika_shop/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Обёртка для widget-тестов: тема + русская локализация.
Widget wrapWithApp(Widget child) {
  return MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('ru'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: appLocalizationsDelegates,
    home: Scaffold(body: child),
  );
}
