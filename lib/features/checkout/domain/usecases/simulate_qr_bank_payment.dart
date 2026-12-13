import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../repositories/payment_repository.dart';

/// Имитация: «клиент оплатил QR в приложении банка».
@injectable
class SimulateQrBankPayment {
  const SimulateQrBankPayment(this._repository);

  final PaymentRepository _repository;

  Future<Result<PaymentStatus>> call(String orderId) =>
      _repository.simulateQrBankPayment(orderId);
}
