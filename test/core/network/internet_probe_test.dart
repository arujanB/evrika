import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:evrika_shop/core/network/internet_probe.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_http_adapter.dart';

/// Адаптер, который не может соединиться с сервером.
class _OfflineAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );

  @override
  void close({bool force = false}) {}
}

void main() {
  Dio dioWith(HttpClientAdapter adapter) =>
      Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
        ..httpClientAdapter = adapter;

  test('200 → интернет есть', () async {
    final FakeHttpAdapter adapter =
        FakeHttpAdapter((_) => (status: 200, body: {'status': 'ok'}));

    expect(await HttpInternetProbe(dioWith(adapter)).hasInternet(), isTrue);
    expect(adapter.requests.single.path, HttpInternetProbe.path);
  });

  test('ответ с ошибкой (500) → интернет всё равно есть', () async {
    final FakeHttpAdapter adapter =
        FakeHttpAdapter((_) => (status: 500, body: null));

    expect(await HttpInternetProbe(dioWith(adapter)).hasInternet(), isTrue);
  });

  test('ошибка соединения → интернета нет', () async {
    expect(
      await HttpInternetProbe(dioWith(_OfflineAdapter())).hasInternet(),
      isFalse,
    );
  });
}
