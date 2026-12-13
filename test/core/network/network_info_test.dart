import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:evrika_shop/core/network/internet_probe.dart';
import 'package:evrika_shop/core/network/network_info.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockConnectivity extends Mock implements Connectivity {}

class _MockProbe extends Mock implements InternetProbe {}

void main() {
  late _MockConnectivity connectivity;
  late _MockProbe probe;
  late ConnectivityNetworkInfo info;

  setUp(() {
    connectivity = _MockConnectivity();
    probe = _MockProbe();
    info = ConnectivityNetworkInfo(connectivity, probe);
  });

  group('isOnline', () {
    test('нет подключения → false, проверочный запрос не делается', () async {
      when(() => connectivity.checkConnectivity())
          .thenAnswer((_) async => [ConnectivityResult.none]);

      expect(await info.isOnline, isFalse);
      verifyNever(() => probe.hasInternet());
    });

    test('Wi-Fi и интернет есть → true', () async {
      when(() => connectivity.checkConnectivity())
          .thenAnswer((_) async => [ConnectivityResult.wifi]);
      when(() => probe.hasInternet()).thenAnswer((_) async => true);

      expect(await info.isOnline, isTrue);
    });

    test('Wi-Fi без интернета → false', () async {
      when(() => connectivity.checkConnectivity())
          .thenAnswer((_) async => [ConnectivityResult.wifi]);
      when(() => probe.hasInternet()).thenAnswer((_) async => false);

      expect(await info.isOnline, isFalse);
    });
  });

  test(
    'onStatusChange: переводит события в true/false и убирает повторы',
    () async {
      final StreamController<List<ConnectivityResult>> events =
          StreamController<List<ConnectivityResult>>();
      when(() => connectivity.onConnectivityChanged)
          .thenAnswer((_) => events.stream);
      when(() => probe.hasInternet()).thenAnswer((_) async => true);

      final Future<List<bool>> statuses = info.onStatusChange.toList();
      events
        ..add([ConnectivityResult.none])
        ..add([ConnectivityResult.none]) // повтор — отфильтруется
        ..add([ConnectivityResult.mobile])
        ..add([ConnectivityResult.wifi, ConnectivityResult.mobile]) // повтор
        ..add([ConnectivityResult.none]);
      await events.close();

      expect(await statuses, [false, true, false]);
    },
  );
}
