import 'package:injectable/injectable.dart';

import '../repositories/notification_repository.dart';

/// Следить, что уведомления изменились (создано новое),
/// чтобы счётчик на колокольчике обновился сам.
@injectable
class WatchNotificationsChanges {
  const WatchNotificationsChanges(this._repository);

  final NotificationRepository _repository;

  Stream<void> call() => _repository.watchChanges();
}
