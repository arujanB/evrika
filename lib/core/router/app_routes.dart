/// Пути экранов. Используем константы, а не строки в коде,
/// чтобы опечатка в пути ловилась компилятором.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String catalog = '/catalog';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';

  /// Настройки вложены в профиль: открываются внутри вкладки «Профиль».
  /// [settingsSegment] — относительный путь для GoRoute, [settings] — полный.
  static const String settingsSegment = 'settings';
  static const String settings = '$profile/$settingsSegment';

  /// Вход и регистрация открываются на весь экран, без нижней панели.
  static const String login = '/login';
  static const String register = '/register';

  /// Оформление заказа. Маршрута пока нет, но путь уже защищён
  /// (см. `auth_guard.dart`): нужен вход.
  static const String checkout = '/checkout';

  /// Куда вернуться после входа: `/login?from=/orders`.
  static const String fromParam = 'from';

  /// [path] с параметром `from`, если он есть.
  static String withFrom(String path, String? from) => from == null
      ? path
      : Uri(path: path, queryParameters: {fromParam: from}).toString();
}
