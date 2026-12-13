import 'package:injectable/injectable.dart';

/// Текущее время. Отдельный класс, чтобы в тестах подменить его моком
/// и проверить, какое время записалось в кэш.
@lazySingleton
class Clock {
  const Clock();

  DateTime now() => DateTime.now();
}
