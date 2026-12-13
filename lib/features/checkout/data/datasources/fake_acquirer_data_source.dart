import 'package:injectable/injectable.dart';

import '../../../orders/data/datasources/orders_remote_data_source.dart';
import '../../../orders/data/mappers/order_mapper.dart';
import '../../../orders/data/models/order_dto.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../domain/demo_cards.dart';

/// Имитация банка-эквайера. Настоящего банка нет, поэтому «банк» сам
/// решает исход и записывает его в заказ через `PUT /orders/{id}`.
///
/// Данные карты никуда не отправляются: по номеру только выбирается
/// исход (см. [declinedTestCardNumber]), срок и CVV не нужны вовсе.
@lazySingleton
class FakeAcquirerDataSource {
  FakeAcquirerDataSource(
    this._orders, {
    @ignoreParam this.bankDelay = const Duration(seconds: 1),
  });

  final OrdersRemoteDataSource _orders;

  /// Сколько «банк» думает. В тестах — `Duration.zero`.
  final Duration bankDelay;

  /// Списать оплату картой. [cardNumber] — только цифры.
  Future<OrderDto> chargeCard(String orderId, String cardNumber) async {
    await Future<void>.delayed(bankDelay);
    final PaymentStatus status = cardNumber == declinedTestCardNumber
        ? PaymentStatus.failed
        : PaymentStatus.paid;
    return _orders.updateOrder(orderId, paymentStatusUpdate(status));
  }
}
