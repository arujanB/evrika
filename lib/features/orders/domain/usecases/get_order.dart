// `hide Order`: в injectable есть своя аннотация Order (порядок регистрации).
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../entities/order.dart';
import '../repositories/order_repository.dart';

/// Свежий заказ с сервера (детали, опрос статуса оплаты).
@injectable
class GetOrder {
  const GetOrder(this._repository);

  final OrderRepository _repository;

  Future<Result<Order>> call(String id) => _repository.getOrder(id);
}
