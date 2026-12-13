/// Демо-значения для имитации логистики: бэкенда нет, поэтому курьеров,
/// сортировочные центры и коды получения «придумывает» data-слой.
///
/// Выбор детерминированный (от номера заказа и отправления), чтобы
/// одно и то же отправление всегда получало одни и те же данные,
/// а тесты не зависели от случайности.
abstract final class DemoLogistics {
  /// Вымышленные курьерские службы.
  static const List<String> courierServices = [
    'Evrika Express',
    'Dala Courier',
    'Steppe Logistics',
  ];

  /// Сортировочный центр по РЦ отправления: (название, город).
  static const Map<String, (String, String)> sortingCenters = {
    'dc-almaty': ('СЦ Алматы-Север', 'Алматы'),
    'dc-astana': ('СЦ Астана-Восток', 'Астана'),
    'dc-shymkent': ('СЦ Шымкент-Юг', 'Шымкент'),
  };

  /// Если РЦ незнакомый.
  static const (String, String) defaultSortingCenter = (
    'СЦ Караганда-Центр',
    'Караганда',
  );

  /// Окно доставки начинается через час и длится два.
  static const Duration windowDelay = Duration(hours: 1);
  static const Duration windowLength = Duration(hours: 2);

  /// Простой хеш строки (полиномиальный, как в Java). Не `String.hashCode`:
  /// он не обязан совпадать между запусками и платформами.
  static int seed(String orderId, String shipmentId) {
    int hash = 0;
    for (final int unit in '$orderId-$shipmentId'.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    return hash;
  }

  static String courierService(int seed) =>
      courierServices[seed % courierServices.length];

  static (String, String) sortingCenter(String dcId) =>
      sortingCenters[dcId] ?? defaultSortingCenter;

  /// Код получения из 6 цифр, без ведущего нуля.
  static String pickupCode(int seed) => '${100000 + seed % 900000}';
}
