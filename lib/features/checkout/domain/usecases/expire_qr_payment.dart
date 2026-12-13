import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../../orders/domain/repositories/order_repository.dart';

/// Время QR вышло. Сначала проверяем свежий статус: если банк успел
/// оплатить в последнюю секунду, заказ оплачен, а не просрочен.
/// Возвращает итоговый статус оплаты.
@injectable
class ExpireQrPayment {
  const ExpireQrPayment(this._repository);

  final OrderRepository _repository;

  Future<Result<PaymentStatus>> call(String orderId) async {
    final Result<Order> current = await _repository.getOrder(orderId);
    if (current case Success(value: Order(paymentStatus: PaymentStatus.paid))) {
      return const Success(PaymentStatus.paid);
    }
    final Result<Order> updated = await _repository.updatePaymentStatus(
      orderId,
      PaymentStatus.expired,
    );
    return switch (updated) {
      Success(:final value) => Success(value.paymentStatus),
      Err(:final failure) => Err(failure),
    };
  }
}
