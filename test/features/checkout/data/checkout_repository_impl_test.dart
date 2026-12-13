import 'package:dio/dio.dart';
import 'package:evrika_shop/core/error/failure.dart';
import 'package:evrika_shop/core/error/result.dart';
import 'package:evrika_shop/core/network/content/content_record_dto.dart';
import 'package:evrika_shop/core/network/content/content_remote_data_source.dart';
import 'package:evrika_shop/features/checkout/data/repositories/checkout_repository_impl.dart';
import 'package:evrika_shop/features/checkout/domain/entities/checkout_config.dart';
import 'package:evrika_shop/features/checkout/domain/entities/store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/dio_errors.dart';

class _MockRemote extends Mock implements ContentRemoteDataSource {}

ContentRecordDto _store(int id, String city, String address) =>
    ContentRecordDto(
      type: 'store',
      data: {
        'storeId': id,
        'city': city,
        'address': address,
        'lat': 43.2,
        'lng': 76.9,
        'workHours': '10:00–21:00',
        'phone': '+7727',
      },
    );

void main() {
  late _MockRemote remote;
  late CheckoutRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    repository = CheckoutRepositoryImpl(remote);
  });

  group('fetchConfig', () {
    test('первая запись config → entity с Duration', () async {
      when(() => remote.getContent(type: 'config')).thenAnswer(
        (_) async => const [
          ContentRecordDto(
            type: 'config',
            data: {
              'cashOnDeliveryEnabled': true,
              'qrPollIntervalSec': 3,
              'qrTimeoutSec': 120,
              'qrAutoPayDelaySec': 10,
            },
          ),
        ],
      );

      final result = await repository.fetchConfig();

      expect(
        (result as Success<CheckoutConfig>).value,
        const CheckoutConfig(
          cashOnDeliveryEnabled: true,
          qrPollInterval: Duration(seconds: 3),
          qrTimeout: Duration(seconds: 120),
          qrAutoPayDelay: Duration(seconds: 10),
        ),
      );
    });

    test('mockapi нашёл подстроку (другой type) → не берём', () async {
      when(() => remote.getContent(type: 'config')).thenAnswer(
        (_) async => const [
          ContentRecordDto(
            type: 'configX',
            data: {'cashOnDeliveryEnabled': true},
          ),
        ],
      );

      final result = await repository.fetchConfig();

      expect((result as Success<CheckoutConfig>).value, const CheckoutConfig());
    });

    test('404 → значения по умолчанию (наличные выключены)', () async {
      when(() => remote.getContent(type: 'config'))
          .thenThrow(dioError(DioExceptionType.badResponse, status: 404));

      final result = await repository.fetchConfig();

      expect(
        (result as Success<CheckoutConfig>).value.cashOnDeliveryEnabled,
        isFalse,
      );
    });

    test('0 секунд → минимум 1 секунда', () async {
      when(() => remote.getContent(type: 'config')).thenAnswer(
        (_) async => const [
          ContentRecordDto(type: 'config', data: {'qrPollIntervalSec': 0}),
        ],
      );

      final result = await repository.fetchConfig();

      expect(
        (result as Success<CheckoutConfig>).value.qrPollInterval,
        const Duration(seconds: 1),
      );
    });

    test('нет сети → NetworkFailure', () async {
      when(() => remote.getContent(type: 'config'))
          .thenThrow(dioError(DioExceptionType.connectionError));

      final result = await repository.fetchConfig();

      expect((result as Err<CheckoutConfig>).failure, isA<NetworkFailure>());
    });
  });

  group('fetchStores', () {
    test('сортировка по городу, затем по адресу', () async {
      when(() => remote.getContent(type: 'store')).thenAnswer(
        (_) async => [
          _store(3, 'Астана', 'пр. Туран, 37'),
          _store(2, 'Алматы', 'ул. Розыбакиева, 247'),
          _store(1, 'Алматы', 'пр. Абая, 44'),
        ],
      );

      final result = await repository.fetchStores();

      final List<Store> stores = (result as Success<List<Store>>).value;
      expect(stores.map((s) => s.id), [1, 2, 3]);
      expect(
        stores.first,
        const Store(
          id: 1,
          city: 'Алматы',
          address: 'пр. Абая, 44',
          workHours: '10:00–21:00',
          phone: '+7727',
        ),
      );
    });

    test('запись без storeId → ServerFailure', () async {
      when(() => remote.getContent(type: 'store')).thenAnswer(
        (_) async => const [
          ContentRecordDto(type: 'store', data: {'city': 'X'}),
        ],
      );

      final result = await repository.fetchStores();

      expect((result as Err<List<Store>>).failure, isA<ServerFailure>());
    });
  });
}
