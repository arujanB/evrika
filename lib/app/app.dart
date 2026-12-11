import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/l10n/l10n_delegates.dart';
import '../core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.router,
    this.locale = const Locale('ru'),
  });

  /// Роутер передаём снаружи (из DI), чтобы в тестах можно было дать свой.
  final GoRouter router;

  /// Текущая локаль. В шаге с настройками её будет выбирать пользователь.
  final Locale locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: router,
    );
  }
}
