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
}
