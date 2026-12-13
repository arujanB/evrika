import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/network/api_config.dart';
import '../models/dummy_json_product_dto.dart';
import '../models/dummy_json_products_response_dto.dart';

part 'dummy_json_products_data_source.g.dart';

/// Товары DummyJSON. Эндпоинты публичные; токен, если он есть,
/// интерсептор добавит — серверу он не мешает.
@lazySingleton
@RestApi()
abstract class DummyJsonProductsDataSource {
  @factoryMethod
  factory DummyJsonProductsDataSource(@Named(DioNames.dummyJson) Dio dio) =
      _DummyJsonProductsDataSource;

  @GET('/products/category/{slug}')
  Future<DummyJsonProductsResponseDto> getCategoryProducts(
    @Path('slug') String slug,
    @Query('limit') int limit,
    @Query('skip') int skip,
  );

  @GET('/products/{id}')
  Future<DummyJsonProductDto> getProduct(@Path('id') int id);
}
