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
  String get commonRetry => 'Повторить';

  @override
  String get errorGeneric => 'Что-то пошло не так';

  @override
  String get quantityIncrease => 'Увеличить количество';

  @override
  String get quantityDecrease => 'Уменьшить количество';

  @override
  String get navHome => 'Главная';

  @override
  String get navCatalog => 'Каталог';

  @override
  String get navCart => 'Корзина';

  @override
  String get navOrders => 'Заказы';

  @override
  String get navProfile => 'Профиль';

  @override
  String get stubMessage => 'Раздел в разработке';
}
