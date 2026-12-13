import 'dart:convert';

/// Формат записи кэша в hive: JSON `{"savedAt": "<ISO-8601>", "payload": ...}`.
///
/// Время сохраняем рядом с данными, чтобы офлайн-баннер мог показать,
/// когда данные обновлялись в последний раз.
abstract final class CacheCodec {
  static const String _savedAt = 'savedAt';
  static const String _payload = 'payload';

  /// [payload] — то, что умеет `jsonEncode`: Map, List, строки, числа.
  static String encode(DateTime savedAt, Object? payload) => jsonEncode({
    _savedAt: savedAt.toUtc().toIso8601String(),
    _payload: payload,
  });

  /// `null`, если запись не в нашем формате. Испорченный JSON бросает
  /// `FormatException` — его ловит репозиторий и отдаёт `CacheFailure`.
  static ({DateTime savedAt, Object? payload})? decode(String raw) {
    final Object? json = jsonDecode(raw);
    if (json is! Map<String, dynamic>) return null;
    final Object? savedAt = json[_savedAt];
    if (savedAt is! String) return null;
    final DateTime? time = DateTime.tryParse(savedAt);
    if (time == null) return null;
    return (savedAt: time.toLocal(), payload: json[_payload]);
  }
}
