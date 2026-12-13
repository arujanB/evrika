import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/content/content_record_dto.dart';
import '../../../../core/network/content/content_remote_data_source.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/storage/cache_codec.dart';
import '../../../../core/storage/cached.dart';
import '../../../../core/utils/clock.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/catalog_local_data_source.dart';
import '../mappers/category_mapper.dart';
import '../models/category_data_dto.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository {
  const CategoryRepositoryImpl(this._remote, this._local, this._clock);

  final ContentRemoteDataSource _remote;
  final CatalogLocalDataSource _local;
  final Clock _clock;

  @override
  Future<Result<Cached<List<Category>>?>> getCachedCategories() async {
    try {
      final String? raw = _local.readCategories();
      if (raw == null) return const Success(null);
      final decoded = CacheCodec.decode(raw);
      final Object? payload = decoded?.payload;
      if (decoded == null || payload is! List<Object?>) {
        return const Success(null);
      }
      final List<CategoryDataDto> dtos = [
        for (final Object? item in payload)
          CategoryDataDto.fromJson(item as Map<String, dynamic>),
      ];
      return Success(Cached(_toEntities(dtos), decoded.savedAt));
    } catch (e) {
      // Ошибка hive или испорченная запись.
      return Err(CacheFailure(e));
    }
  }

  @override
  Future<Result<Cached<List<Category>>>> fetchCategories() async {
    final List<CategoryDataDto> dtos;
    try {
      final List<ContentRecordDto> records = await _remote.getContent(
        type: ContentType.category,
      );
      dtos = [
        for (final ContentRecordDto r in records)
          // mockapi ищет подстроку — перепроверяем точное совпадение.
          if (r.type == ContentType.category) CategoryDataDto.fromJson(r.data),
      ];
    } on DioException catch (e) {
      // mockapi отвечает 404, если по фильтру ничего не нашлось.
      if (e.response?.statusCode == 404) {
        return Success(Cached(const [], _clock.now()));
      }
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ не в ожидаемом формате.
      return Err(ServerFailure(cause: e));
    }

    final DateTime now = _clock.now();
    try {
      await _local.writeCategories(
        CacheCodec.encode(now, [for (final d in dtos) d.toJson()]),
      );
    } catch (_) {
      // Кэш не обновился — не страшно: свежие данные уже есть.
    }
    return Success(Cached(_toEntities(dtos), now));
  }

  /// DTO → entity без неизвестных записей, по возрастанию `order`.
  static List<Category> _toEntities(List<CategoryDataDto> dtos) {
    final List<Category> result = [
      for (final CategoryDataDto d in dtos) ?d.toEntity(),
    ];
    result.sort((a, b) => a.order.compareTo(b.order));
    return result;
  }
}
