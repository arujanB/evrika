import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../orders/data/mappers/order_mapper.dart';
import '../../../orders/domain/entities/order_enums.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/fake_acquirer_data_source.dart';

@LazySingleton(as: PaymentRepository)
class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._acquirer);

  final FakeAcquirerDataSource _acquirer;

  @override
  Future<Result<PaymentStatus>> payByCard(
    String orderId,
    String cardNumber,
  ) async {
    try {
      final order = await _acquirer.chargeCard(orderId, cardNumber);
      return Success(order.toEntity().paymentStatus);
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      return Err(ServerFailure(cause: e));
    }
  }
}
