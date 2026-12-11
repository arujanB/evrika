import 'failure.dart';

/// Результат операции: либо значение [Success], либо ошибка [Err].
///
/// Разбираем через `switch`:
/// ```dart
/// switch (result) {
///   case Success(:final value): ...
///   case Err(:final failure): ...
/// }
/// ```
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

/// Названо `Err`, а не `Error`, чтобы не конфликтовать с `Error` из dart:core.
final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;
}
