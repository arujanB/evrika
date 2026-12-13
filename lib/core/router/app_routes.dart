/// Пути экранов. Используем константы, а не строки в коде,
/// чтобы опечатка в пути ловилась компилятором.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String catalog = '/catalog';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';

  /// Товары категории внутри вкладки «Каталог»: `/catalog/tv`.
  static const String categoryIdParam = 'categoryId';
  static String categoryProducts(String categoryId) => '$catalog/$categoryId';

  /// Карточка товара на весь экран: `/product/10001`.
  static const String product = '/product';
  static const String productIdParam = 'productId';
  static String productDetails(int id) => '$product/$id';

  /// Настройки вложены в профиль: открываются внутри вкладки «Профиль».
  /// [settingsSegment] — относительный путь для GoRoute, [settings] — полный.
  static const String settingsSegment = 'settings';
  static const String settings = '$profile/$settingsSegment';

  /// Вход и регистрация открываются на весь экран, без нижней панели.
  ///
  /// Вход открывать только через `context.go`, не `push`: go_router передаёт
  /// в redirect адрес, открытый через `go`, а экраны из `push` в нём не видны.
  /// Иначе после входа redirect не уведёт с экрана входа, а следующий `push`
  /// продублирует страницу в стеке. Регистрацию можно `push` поверх входа:
  /// под ней в адресе остаётся `/login`.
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
