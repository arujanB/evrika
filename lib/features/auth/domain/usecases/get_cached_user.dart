import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Профиль из кэша — для мгновенного автовхода на старте, даже без сети.
@injectable
class GetCachedUser {
  const GetCachedUser(this._repository);

  final AuthRepository _repository;

  Future<Result<User?>> call() => _repository.getCachedUser();
}
