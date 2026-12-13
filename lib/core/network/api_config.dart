/// Адреса API и таймауты. Секретов здесь нет: это публичные мок-сервисы,
/// подробности — в README, раздел «Источники данных».
abstract final class ApiConfig {
  /// Авторизация и часть каталога (смартфоны, ноутбуки, аксессуары).
  static const String dummyJsonBaseUrl = 'https://dummyjson.com';

  /// Ресурсы `/content` и `/orders`.
  static const String mockApiBaseUrl =
      'https://6b1d774b7373e3cd83ed2804.mockapi.io';

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
}

/// Имена Dio-клиентов в DI (`@Named`).
abstract final class DioNames {
  static const String dummyJson = 'dummyJson';
  static const String mockApi = 'mockApi';

  /// DummyJSON без `AuthInterceptor`: для refresh и повтора запросов.
  static const String dummyJsonRefresh = 'dummyJsonRefresh';
}
