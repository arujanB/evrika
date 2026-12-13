import 'dart:async';

import 'package:injectable/injectable.dart';

/// Сообщает, что заказы изменились у нас в приложении: создан новый
/// или сменился статус оплаты. Экраны заказов слушают и обновляются сами,
/// иначе вкладка «Заказы» показывала бы старый список до pull-to-refresh.
@lazySingleton
class OrdersChanges {
  final StreamController<void> _changed = StreamController<void>.broadcast();

  Stream<void> get stream => _changed.stream;

  void notify() => _changed.add(null);

  @disposeMethod
  Future<void> dispose() => _changed.close();
}
