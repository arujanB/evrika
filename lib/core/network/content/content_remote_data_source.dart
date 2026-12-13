import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../api_config.dart';
import 'content_record_dto.dart';

part 'content_remote_data_source.g.dart';

/// Ресурс mockapi `/content`. Лежит в core: его читают несколько фич
/// (каталог, товары, главная, конфиг, уведомления).
///
/// Особенности mockapi (README): фильтр `?field=value` ищет **подстроку**,
/// поэтому вызывающий код перепроверяет точное совпадение `type` и `key`.
/// Параметры со значением `null` retrofit в запрос не добавляет.
@lazySingleton
@RestApi()
abstract class ContentRemoteDataSource {
  @factoryMethod
  factory ContentRemoteDataSource(@Named(DioNames.mockApi) Dio dio) =
      _ContentRemoteDataSource;

  /// [page] у mockapi начинается с 1.
  @GET('/content')
  Future<List<ContentRecordDto>> getContent({
    @Query('type') required String type,
    @Query('key') String? key,
    @Query('page') int? page,
    @Query('limit') int? limit,
    @Query('sortBy') String? sortBy,
    @Query('order') String? order,
  });

  /// Новая запись (уведомление). Отвечает созданной записью с `id`.
  @POST('/content')
  Future<ContentRecordDto> createContent(@Body() ContentRecordRequestDto body);

  /// Заменить `data` записи [id] (отметить уведомление прочитанным).
  @PUT('/content/{id}')
  Future<ContentRecordDto> updateContent(
    @Path('id') String id,
    @Body() ContentDataUpdateDto body,
  );
}
