import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Подменяет сеть в Dio: запоминает запросы и отвечает тем,
/// что вернёт [respond]. Пакеты для этого не нужны.
class FakeHttpAdapter implements HttpClientAdapter {
  FakeHttpAdapter(this.respond);

  final FakeResponse Function(RequestOptions options) respond;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final FakeResponse r = respond(options);
    return ResponseBody.fromString(
      jsonEncode(r.body),
      r.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Ответ для [FakeHttpAdapter]: код и JSON-тело.
typedef FakeResponse = ({int status, Object? body});
