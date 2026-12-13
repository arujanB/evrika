// `hide Order`: в injectable есть своя аннотация Order (порядок регистрации).
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/order.dart';
import '../repositories/order_repository.dart';

/// Мои заказы с сервера, новые сверху.
@injectable
class FetchOrders {
  const FetchOrders(this._repository);

  final OrderRepository _repository;

  Future<Result<Cached<List<Order>>>> call(int userId) =>
      _repository.fetchOrders(userId);
}
