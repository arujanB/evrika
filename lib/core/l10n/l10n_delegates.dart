import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

/// Делегаты локализации приложения.
///
/// Свой список вместо `AppLocalizations.localizationsDelegates`:
/// сгенерированный ссылается на устаревшие делегаты из flutter_localizations,
/// а в Flutter 3.50 они переехали в material_ui / cupertino_ui.
const List<LocalizationsDelegate<Object>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];
