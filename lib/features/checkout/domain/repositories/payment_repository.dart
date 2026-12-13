import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order_enums.dart';

/// Оплата заказа. Отказ банка — это не ошибка, а результат
/// [PaymentStatus.failed]; `Err` — только сеть и сервер.
abstract interface class PaymentRepository {
  /// [cardNumber] — только цифры.
  Future<Result<PaymentStatus>> payByCard(String orderId, String cardNumber);

  /// Имитация банка для QR: если заказ всё ещё ждёт оплаты — оплатить.
  /// Возвращает итоговый статус (уже `expired` — оплаты не будет).
  Future<Result<PaymentStatus>> simulateQrBankPayment(String orderId);
}
