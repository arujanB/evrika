import 'package:injectable/injectable.dart';

import '../repositories/auth_repository.dart';

/// Поток событий «сессия истекла» (токен не удалось обновить).
@injectable
class WatchSessionExpired {
  const WatchSessionExpired(this._repository);

  final AuthRepository _repository;

  Stream<void> call() => _repository.sessionExpired;
}
