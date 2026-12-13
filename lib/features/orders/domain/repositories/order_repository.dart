import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/order.dart';
import '../entities/order_draft.dart';
import '../entities/order_enums.dart';

/// Заказы на сервере (mockapi `/orders`).
///
/// Оформлять и оплачивать можно только онлайн (без сети — `NetworkFailure`).
/// Список и детали работают offline-first: сначала кэш, потом сеть.
abstract interface class OrderRepository {
  Future<Result<Order>> createOrder(OrderDraft draft);

  /// Заказ как есть, без кэша и без имитации логистики (опрос оплаты).
  Future<Result<Order>> getOrder(String id);

  /// Сменить статус оплаты. Оплачен → заказ уходит в обработку.
  Future<Result<Order>> updatePaymentStatus(String id, PaymentStatus status);

  /// Заказы пользователя из кэша. `null` — кэша нет. Сеть не трогает.
  Future<Result<Cached<List<Order>>?>> getCachedOrders(int userId);

  /// Заказы пользователя с сервера, новые сверху. Заодно двигает
  /// логистику (README, «Имитация логистики») и обновляет кэш.
  Future<Result<Cached<List<Order>>>> fetchOrders(int userId);

  /// Заказ из кэша (открытый раньше или из закэшированного списка).
  Future<Result<Cached<Order>?>> getCachedOrder(String id);

  /// Заказ с сервера с имитацией логистики. Обновляет кэш.
  Future<Result<Cached<Order>>> fetchOrder(String id);

  /// Событие «заказы изменились» (создан заказ, сменилась оплата).
  Stream<void> watchChanges();
}
