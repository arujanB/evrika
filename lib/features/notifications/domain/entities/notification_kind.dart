/// Вид уведомления. Текст на экране берётся из ARB по виду.
/// В JSON — snake_case (`order_created`), перевод — забота маппера.
enum NotificationKind {
  orderCreated,
  paymentSucceeded,
  paymentFailed,
  shipmentStatus,
  promo,
}
