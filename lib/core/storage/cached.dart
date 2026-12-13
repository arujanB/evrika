/// Данные вместе со временем, когда они были получены с сервера.
///
/// Чистый Dart: используется и в domain (репозиторий отдаёт кэш),
/// и в presentation (баннер «Нет сети. Обновлено …»).
class Cached<T> {
  const Cached(this.data, this.updatedAt);

  final T data;

  /// Когда эти данные пришли с сервера.
  final DateTime updatedAt;
}
