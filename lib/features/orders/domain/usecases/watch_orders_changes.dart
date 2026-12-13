import 'package:injectable/injectable.dart';

import '../repositories/order_repository.dart';

/// Use case: следить, что заказы изменились (создан, оплачен),
/// чтобы экраны заказов обновились сами.
@injectable
class WatchOrdersChanges {
  const WatchOrdersChanges(this._repository);

  final OrderRepository _repository;

  Stream<void> call() => _repository.watchChanges();
}
