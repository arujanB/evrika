import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/theme/app_theme.dart';
import 'placeholder_page.dart';

class App extends StatelessWidget {
  const App({super.key, this.locale = const Locale('ru')});

  /// Текущая локаль. Позже её будет выбирать пользователь в настройках.
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      // Свой список вместо AppLocalizations.localizationsDelegates:
      // сгенерированный ссылается на устаревшие делегаты из
      // flutter_localizations, а в 3.50 они переехали в material_ui/cupertino_ui.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: const PlaceholderPage(),
    );
  }
}
