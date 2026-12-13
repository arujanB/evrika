/// Ошибка, которую репозиторий отдаёт наверх вместо исключения.
///
/// `sealed`: все варианты известны компилятору, и `switch` по [Failure]
/// заставит обработать каждый.
sealed class Failure {
  const Failure([this.cause]);

  /// Исходное исключение — для логов и отладки, в UI не показываем.
  final Object? cause;
}

/// Не удалось прочитать или записать локальное хранилище (hive).
final class CacheFailure extends Failure {
  const CacheFailure([super.cause]);
}

/// Нет соединения или сервер не ответил вовремя.
/// UI показывает «нет сети» и данные из кэша.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.cause]);
}

/// Сервер ответил 401: токена нет, он истёк и обновить его не удалось.
final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.cause]);
}

/// Неверный email/телефон или пароль при входе.
/// Не уточняем, что именно не так: так не раскрываем, есть ли такой аккаунт.
final class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure([super.cause]);
}

/// Сервер ответил ошибкой (4xx/5xx, кроме 401) или прислал не то,
/// что мы ожидали. [statusCode] — `null`, если HTTP-ответа не было.
final class ServerFailure extends Failure {
  const ServerFailure({this.statusCode, Object? cause}) : super(cause);

  final int? statusCode;
}
