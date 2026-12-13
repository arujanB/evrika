import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/entities/order_draft.dart';
import '../../../orders/domain/repositories/order_repository.dart';

/// Создать заказ на сервере. Черновик уже проверен `OrderDraftValidator`.
/// Адрес отправляем без пробелов по краям.
@injectable
class PlaceOrder {
  const PlaceOrder(this._repository);

  final OrderRepository _repository;

  Future<Result<Order>> call(OrderDraft draft) =>
      _repository.createOrder(draft.copyWith(address: draft.address?.trim()));
}
