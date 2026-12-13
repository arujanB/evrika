/// Пути экранов. Используем константы, а не строки в коде,
/// чтобы опечатка в пути ловилась компилятором.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String catalog = '/catalog';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';

  /// Заказ внутри вкладки «Заказы»: `/orders/12`. Параметр — [orderIdParam].
  static String orderDetails(String orderId) => '$orders/$orderId';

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

  /// Уведомления на весь экран, поверх вкладок. Путь защищён: нужен вход.
  static const String notifications = '/notifications';
  static const String register = '/register';

  /// Оформление заказа на весь экран. Путь защищён
  /// (см. `auth_guard.dart`): нужен вход.
  static const String checkout = '/checkout';

  /// Оплата и итог заказа — тоже на весь экран и тоже под защитой
  /// (`/checkout/...`). Отдельные маршруты верхнего уровня, а не вложенные:
  /// экран оплаты заменяет оформление, а не ложится поверх него.
  static const String orderIdParam = 'orderId';
  static const String checkoutCardPath = '$checkout/card/:$orderIdParam';
  static const String checkoutQrPath = '$checkout/qr/:$orderIdParam';
  static const String checkoutSuccessPath = '$checkout/success/:$orderIdParam';

  /// [repay] — оплата уже созданного заказа со страницы заказа:
  /// корзину не чистим, после оплаты возвращаемся к заказу.
  static const String repayParam = 'repay';
  static String checkoutCard(String orderId, {bool repay = false}) =>
      _withRepay('$checkout/card/$orderId', repay);
  static String checkoutQr(String orderId, {bool repay = false}) =>
      _withRepay('$checkout/qr/$orderId', repay);
  static String _withRepay(String path, bool repay) => repay
      ? Uri(path: path, queryParameters: {repayParam: '1'}).toString()
      : path;
  static String checkoutSuccess(String orderId) => '$checkout/success/$orderId';

  /// Куда вернуться после входа: `/login?from=/orders`.
  static const String fromParam = 'from';

  /// [path] с параметром `from`, если он есть.
  static String withFrom(String path, String? from) => from == null
      ? path
      : Uri(path: path, queryParameters: {fromParam: from}).toString();
}
