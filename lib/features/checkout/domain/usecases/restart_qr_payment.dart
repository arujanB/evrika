import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../../orders/domain/repositories/order_repository.dart';

/// «Повторить» после истечения QR: тот же заказ снова ждёт оплаты.
@injectable
class RestartQrPayment {
  const RestartQrPayment(this._repository);

  final OrderRepository _repository;

  Future<Result<Order>> call(String orderId) =>
      _repository.updatePaymentStatus(orderId, PaymentStatus.pending);
}
