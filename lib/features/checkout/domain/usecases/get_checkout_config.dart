import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/checkout_config.dart';
import '../repositories/checkout_repository.dart';

/// Только конфиг (экрану QR магазины не нужны).
@injectable
class GetCheckoutConfig {
  const GetCheckoutConfig(this._repository);

  final CheckoutRepository _repository;

  Future<Result<CheckoutConfig>> call() => _repository.fetchConfig();
}
