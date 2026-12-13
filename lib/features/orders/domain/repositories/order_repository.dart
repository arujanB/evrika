import '../../../../core/error/result.dart';
import '../entities/order.dart';
import '../entities/order_draft.dart';
import '../entities/order_enums.dart';

/// Заказы на сервере (mockapi `/orders`). Без сети — `NetworkFailure`:
/// оформлять и оплачивать заказы можно только онлайн.
abstract interface class OrderRepository {
  Future<Result<Order>> createOrder(OrderDraft draft);

  Future<Result<Order>> getOrder(String id);

  /// Сменить статус оплаты. Оплачен → заказ уходит в обработку.
  Future<Result<Order>> updatePaymentStatus(String id, PaymentStatus status);
}
