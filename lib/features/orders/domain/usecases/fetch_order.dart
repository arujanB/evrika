// `hide Order`: в injectable есть своя аннотация Order (порядок регистрации).
import 'package:injectable/injectable.dart' hide Order;

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/order.dart';
import '../repositories/order_repository.dart';

/// Свежий заказ с сервера для экрана заказа (с движением отправлений).
@injectable
class FetchOrder {
  const FetchOrder(this._repository);

  final OrderRepository _repository;

  Future<Result<Cached<Order>>> call(String id) => _repository.fetchOrder(id);
}
