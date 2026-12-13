/// Статусы и способы из заказа. В JSON они в snake_case
/// (`awaiting_payment`), перевод строк — забота маппера в слое data.
library;

enum OrderStatus { awaitingPayment, processing, completed, cancelled }

enum PaymentMethod { card, qr, cash }

enum PaymentStatus { pending, paid, failed, expired }

enum DeliveryType { delivery, pickup }

/// Ровно 8 статусов отправления, строго по порядку: лента статусов
/// на экране заказа показывает их в этой последовательности.
enum ShipmentStatus {
  /// Принят: номер и дата заказа.
  accepted,

  /// Обработан: подтверждён магазином.
  processed,

  /// Собран на складе (в РЦ).
  assembled,

  /// Передан курьеру: имя курьерской службы.
  handedToCourier,

  /// Передан в сортировочный центр: название и город центра.
  atSortingCenter,

  /// Едет к покупателю: ожидаемая дата доставки.
  outForDelivery,

  /// Ожидает покупателя: код получения + адрес пункта или окно доставки.
  awaitingCustomer,

  /// Вручён: дата вручения.
  delivered;

  /// Следующий статус. У [delivered] следующего нет.
  ShipmentStatus? get next =>
      index + 1 < values.length ? values[index + 1] : null;
}
