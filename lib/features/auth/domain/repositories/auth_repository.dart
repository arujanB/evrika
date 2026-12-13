import '../../../../core/error/result.dart';
import '../entities/login_identifier.dart';
import '../entities/registration_data.dart';
import '../entities/user.dart';

/// Контракт авторизации. Реализация — в слое data.
abstract interface class AuthRepository {
  /// Найти пользователя по email/телефону и войти.
  /// Неверные данные → `InvalidCredentialsFailure`.
  Future<Result<User>> login(LoginIdentifier identifier, String password);

  /// Зарегистрировать (имитация) и войти.
  Future<Result<User>> register(RegistrationData data);

  /// Профиль из кэша. `null`, если пользователь не входил
  /// (нет токенов) или кэш пуст. Сеть не трогает.
  Future<Result<User?>> getCachedUser();

  /// Свежий профиль с сервера (`/auth/me`), заодно обновляет кэш.
  /// Нет токенов или сессия истекла → `UnauthorizedFailure`.
  Future<Result<User>> fetchCurrentUser();

  /// Стереть токены и кэш профиля.
  Future<Result<void>> logout();

  /// Сессия истекла: токен не удалось обновить.
  Stream<void> get sessionExpired;
}
