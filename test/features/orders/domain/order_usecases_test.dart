import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/features/orders/domain/entities/order.dart';
import 'package:evrika_shop/features/orders/domain/entities/order_enums.dart';
import 'package:evrika_shop/features/orders/domain/repositories/order_repository.dart';
import 'package:evrika_shop/features/orders/domain/usecases/get_order.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OrderRepository {}

void main() {
  test('GetOrder отдаёт заказ из репозитория', () async {
    final repository = _MockRepository();
    final order = Order(
      id: '12',
      userId: 1,
      createdAt: DateTime(2026, 12, 12),
      status: OrderStatus.awaitingPayment,
      paymentMethod: PaymentMethod.qr,
      paymentStatus: PaymentStatus.pending,
      deliveryType: DeliveryType.pickup,
      storeId: 1,
      total: 100,
    );
    when(() => repository.getOrder('12'))
        .thenAnswer((_) async => Success(order));

    final result = await GetOrder(repository)('12');

    expect((result as Success<Order>).value, order);
  });
}
