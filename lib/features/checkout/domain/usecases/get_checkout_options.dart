import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/checkout_config.dart';
import '../entities/checkout_options.dart';
import '../entities/store.dart';
import '../repositories/checkout_repository.dart';

/// Конфиг и магазины одним действием. Запросы идут параллельно;
/// не удался любой — ошибка.
@injectable
class GetCheckoutOptions {
  const GetCheckoutOptions(this._repository);

  final CheckoutRepository _repository;

  Future<Result<CheckoutOptions>> call() async {
    final (Result<CheckoutConfig> config, Result<List<Store>> stores) = await (
      _repository.fetchConfig(),
      _repository.fetchStores(),
    ).wait;
    return switch ((config, stores)) {
      (Err(:final failure), _) || (_, Err(:final failure)) => Err(failure),
      (Success(value: final c), Success(value: final s)) => Success(
        CheckoutOptions(config: c, stores: s),
      ),
    };
  }
}
