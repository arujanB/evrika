import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/utils/card_mask.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../repositories/payment_repository.dart';

/// Оплатить заказ картой. Поля уже проверены `CardValidator`;
/// номер приходит с пробелами маски — оставляем только цифры.
@injectable
class PayByCard {
  const PayByCard(this._repository);

  final PaymentRepository _repository;

  Future<Result<PaymentStatus>> call(String orderId, String cardNumber) =>
      _repository.payByCard(orderId, digitsOnly(cardNumber));
}
