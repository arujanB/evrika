/// Ошибка, которую репозиторий отдаёт наверх вместо исключения.
///
/// `sealed`: все варианты известны компилятору, и `switch` по [Failure]
/// заставит обработать каждый. Позже добавятся NetworkFailure и др.
sealed class Failure {
  const Failure([this.cause]);

  /// Исходное исключение — для логов и отладки, в UI не показываем.
  final Object? cause;
}

/// Не удалось прочитать или записать локальное хранилище (hive).
final class CacheFailure extends Failure {
  const CacheFailure([super.cause]);
}
