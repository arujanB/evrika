import 'dart:async';

import 'package:injectable/injectable.dart';

/// Сообщает, что у нас в приложении создано уведомление: колокольчик
/// обновляет счётчик сам (по образцу `OrdersChanges`).
@lazySingleton
class NotificationsChanges {
  final StreamController<void> _changed = StreamController<void>.broadcast();

  Stream<void> get stream => _changed.stream;

  void notify() => _changed.add(null);

  @disposeMethod
  Future<void> dispose() => _changed.close();
}
