import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Проверить сессию на сервере (`/auth/me`) и обновить профиль.
@injectable
class RefreshCurrentUser {
  const RefreshCurrentUser(this._repository);

  final AuthRepository _repository;

  Future<Result<User>> call() => _repository.fetchCurrentUser();
}
