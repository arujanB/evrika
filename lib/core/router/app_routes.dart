/// Пути экранов. Используем константы, а не строки в коде,
/// чтобы опечатка в пути ловилась компилятором.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String catalog = '/catalog';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';
}
