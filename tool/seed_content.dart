// Заливает справочные данные из tool/seed/content_seed.json
// в ресурс mockapi `/content`.
//
// Запуск:
//   fvm dart run tool/seed_content.dart          — только если справочников ещё нет
//   fvm dart run tool/seed_content.dart --reset  — удалить всё, кроме уведомлений, и залить заново
//
// Уведомления (`type: notification`) — это пользовательские данные: скрипт их
// никогда не удаляет, а seed-уведомление добавляет только если уведомлений нет вовсе.
import 'dart:convert';
import 'dart:io';

const String _baseUrl = 'https://6b1d774b7373e3cd83ed2804.mockapi.io';
const String _seedPath = 'tool/seed/content_seed.json';
const String _notificationType = 'notification';

Future<void> main(List<String> args) async {
  final bool reset = args.contains('--reset');
  final HttpClient client = HttpClient();

  try {
    final List<Map<String, dynamic>> seed = await _readSeed();
    final List<Map<String, dynamic>> existing = await _getAll(client);

    final List<Map<String, dynamic>> existingStatic = existing
        .where((r) => r['type'] != _notificationType)
        .toList();
    final bool hasNotifications = existing.any(
      (r) => r['type'] == _notificationType,
    );

    if (existingStatic.isNotEmpty) {
      if (!reset) {
        stderr.writeln(
          'В /content уже есть ${existingStatic.length} справочных записей. '
          'Запустите с --reset, чтобы удалить их и залить заново.',
        );
        exitCode = 1;
        return;
      }
      for (final Map<String, dynamic> record in existingStatic) {
        await _delete(client, '${record['id']}');
      }
      stdout.writeln('Удалено справочных записей: ${existingStatic.length}');
    }

    final List<Map<String, dynamic>> toUpload = seed
        .where((r) => !(hasNotifications && r['type'] == _notificationType))
        .toList();

    for (int i = 0; i < toUpload.length; i++) {
      final Map<String, dynamic> record = toUpload[i];
      final int status = await _post(client, record);
      if (status < 200 || status >= 300) {
        stderr.writeln(
          'Остановлено на записи ${i + 1}/${toUpload.length} '
          '(type=${record['type']}, key=${record['key']}): HTTP $status',
        );
        exitCode = 1;
        return;
      }
      stdout.writeln(
        '[${i + 1}/${toUpload.length}] ${record['type']} ${record['key']}',
      );
    }
    stdout.writeln('Готово: залито ${toUpload.length} записей.');
  } finally {
    client.close();
  }
}

Future<List<Map<String, dynamic>>> _readSeed() async {
  final String raw = await File(_seedPath).readAsString();
  return _asRecords(jsonDecode(raw));
}

Future<List<Map<String, dynamic>>> _getAll(HttpClient client) async {
  final HttpClientRequest request = await client.getUrl(
    Uri.parse('$_baseUrl/content'),
  );
  final HttpClientResponse response = await request.close();
  final String body = await response.transform(utf8.decoder).join();
  if (response.statusCode != 200) {
    throw HttpException('GET /content → HTTP ${response.statusCode}: $body');
  }
  return _asRecords(jsonDecode(body));
}

Future<void> _delete(HttpClient client, String id) async {
  final HttpClientRequest request = await client.deleteUrl(
    Uri.parse('$_baseUrl/content/$id'),
  );
  final HttpClientResponse response = await request.close();
  await response.drain<void>();
  if (response.statusCode != 200) {
    throw HttpException('DELETE /content/$id → HTTP ${response.statusCode}');
  }
}

Future<int> _post(HttpClient client, Map<String, dynamic> record) async {
  final HttpClientRequest request = await client.postUrl(
    Uri.parse('$_baseUrl/content'),
  );
  request.headers.contentType = ContentType.json;
  request.add(utf8.encode(jsonEncode(record)));
  final HttpClientResponse response = await request.close();
  await response.drain<void>();
  return response.statusCode;
}

List<Map<String, dynamic>> _asRecords(Object? json) {
  if (json is! List) {
    throw const FormatException('Ожидался JSON-массив записей');
  }
  return json.whereType<Map<String, dynamic>>().toList();
}
