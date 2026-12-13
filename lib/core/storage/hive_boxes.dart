/// Имена hive-коробок. Они же — имена зависимостей в DI (`@Named`).
abstract final class HiveBoxes {
  static const String settings = 'settings';

  /// Кэш профиля вошедшего пользователя (для офлайна).
  static const String auth = 'auth';

  /// Кэш справочника категорий.
  static const String catalog = 'catalog';

  /// Кэш товаров: первые страницы списков и просмотренные карточки.
  static const String products = 'products';

  /// Корзина. Не кэш, а данные пользователя: работает полностью офлайн.
  static const String cart = 'cart';

  /// Кэш заказов: списки пользователей и открытые заказы.
  static const String orders = 'orders';

  /// Кэш главной: баннеры и «Популярное».
  static const String home = 'home';
}
