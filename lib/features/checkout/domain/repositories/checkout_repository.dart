import '../../../../core/error/result.dart';
import '../entities/checkout_config.dart';
import '../entities/store.dart';

/// Конфиг и магазины с сервера. Без кэша: оформление заказа без сети
/// всё равно недоступно, а условия (наличные, магазины) должны быть свежими.
abstract interface class CheckoutRepository {
  /// Записи конфига нет — значения по умолчанию.
  Future<Result<CheckoutConfig>> fetchConfig();

  /// Магазины по городу, затем по адресу.
  Future<Result<List<Store>>> fetchStores();
}
