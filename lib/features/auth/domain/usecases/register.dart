import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/registration_data.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

/// Зарегистрироваться и сразу войти.
@injectable
class Register {
  const Register(this._repository);

  final AuthRepository _repository;

  Future<Result<User>> call(RegistrationData data) =>
      _repository.register(data);
}
