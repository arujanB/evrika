/// Статусы и способы из заказа. В JSON они в snake_case
/// (`awaiting_payment`), перевод строк — забота маппера в слое data.
library;

enum OrderStatus { awaitingPayment, processing, completed, cancelled }

enum PaymentMethod { card, qr, cash }

enum PaymentStatus { pending, paid, failed, expired }

enum DeliveryType { delivery, pickup }

enum ShipmentStatus {
  created,
  assembling,
  inTransit,
  readyForPickup,
  delivered,
  cancelled,
}
