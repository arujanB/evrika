/// Имена hive-коробок. Они же — имена зависимостей в DI (`@Named`).
abstract final class HiveBoxes {
  static const String settings = 'settings';

  /// Кэш профиля вошедшего пользователя (для офлайна).
  static const String auth = 'auth';
}
