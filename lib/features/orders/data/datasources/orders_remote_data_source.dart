import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/network/api_config.dart';
import '../models/order_dto.dart';
import '../models/order_update_dto.dart';

part 'orders_remote_data_source.g.dart';

/// Ресурс mockapi `/orders`. Код запросов генерирует retrofit.
@lazySingleton
@RestApi()
abstract class OrdersRemoteDataSource {
  @factoryMethod
  factory OrdersRemoteDataSource(@Named(DioNames.mockApi) Dio dio) =
      _OrdersRemoteDataSource;

  /// Ответ — тот же заказ, но уже с `id` от mockapi.
  @POST('/orders')
  Future<OrderDto> createOrder(@Body() OrderDto body);

  /// Заказы пользователя. mockapi ищет подстроку (`userId=1` найдёт и 10),
  /// поэтому репозиторий перепроверяет точное совпадение.
  @GET('/orders')
  Future<List<OrderDto>> getOrders({
    @Query('userId') required int userId,
    @Query('sortBy') required String sortBy,
    @Query('order') required String order,
  });

  @GET('/orders/{id}')
  Future<OrderDto> getOrder(@Path('id') String id);

  @PUT('/orders/{id}')
  Future<OrderDto> updateOrder(
    @Path('id') String id,
    @Body() OrderUpdateDto body,
  );
}
