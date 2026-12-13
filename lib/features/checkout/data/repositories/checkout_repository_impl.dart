import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/content/content_record_dto.dart';
import '../../../../core/network/content/content_remote_data_source.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../domain/entities/checkout_config.dart';
import '../../domain/entities/store.dart';
import '../../domain/repositories/checkout_repository.dart';
import '../mappers/checkout_mapper.dart';
import '../models/checkout_config_dto.dart';
import '../models/store_dto.dart';

@LazySingleton(as: CheckoutRepository)
class CheckoutRepositoryImpl implements CheckoutRepository {
  const CheckoutRepositoryImpl(this._remote);

  final ContentRemoteDataSource _remote;

  @override
  Future<Result<CheckoutConfig>> fetchConfig() async {
    final Result<List<CheckoutConfigDto>> dtos = await _load(
      ContentType.config,
      CheckoutConfigDto.fromJson,
    );
    return switch (dtos) {
      Err(:final failure) => Err(failure),
      // Берём первую запись; записи нет — значения по умолчанию.
      Success(:final value) => Success(
        value.isEmpty ? const CheckoutConfig() : value.first.toEntity(),
      ),
    };
  }

  @override
  Future<Result<List<Store>>> fetchStores() async {
    final Result<List<StoreDto>> dtos = await _load(
      ContentType.store,
      StoreDto.fromJson,
    );
    switch (dtos) {
      case Err(:final failure):
        return Err(failure);
      case Success(:final value):
        final List<Store> stores = [for (final d in value) d.toEntity()];
        stores.sort((a, b) {
          final int byCity = a.city.compareTo(b.city);
          return byCity != 0 ? byCity : a.address.compareTo(b.address);
        });
        return Success(stores);
    }
  }

  /// Записи нужного [type], разобранные через [parse]. mockapi ищет
  /// подстроку — перепроверяем точное совпадение; 404 на фильтре значит
  /// «ничего не нашлось». Разбор `data` тоже внутри `try`: не тот
  /// формат → `ServerFailure`.
  Future<Result<List<T>>> _load<T>(
    String type,
    T Function(Map<String, dynamic> json) parse,
  ) async {
    try {
      final List<ContentRecordDto> records = await _remote.getContent(
        type: type,
      );
      return Success([
        for (final ContentRecordDto r in records)
          if (r.type == type) parse(r.data),
      ]);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return const Success([]);
      return Err(mapDioException(e));
    } catch (e) {
      return Err(ServerFailure(cause: e));
    }
  }
}
