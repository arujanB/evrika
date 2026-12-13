import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/login_identifier.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Войти по email/телефону и паролю.
@injectable
class Login {
  const Login(this._repository);

  final AuthRepository _repository;

  Future<Result<User>> call(LoginIdentifier identifier, String password) =>
      _repository.login(identifier, password);
}
