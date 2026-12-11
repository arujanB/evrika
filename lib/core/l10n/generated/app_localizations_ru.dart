// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Эврика';

  @override
  String get placeholderMessage => 'Каркас приложения готов';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get errorGeneric => 'Что-то пошло не так';

  @override
  String get quantityIncrease => 'Увеличить количество';

  @override
  String get quantityDecrease => 'Уменьшить количество';
}
