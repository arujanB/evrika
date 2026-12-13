import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

import 'internet_probe.dart';

/// Есть ли сеть сейчас и когда это меняется.
///
/// Репозитории спрашивают [isOnline] перед походом в сеть (без сети отдают кэш),
/// а кубиты слушают [onStatusChange], чтобы показать индикатор офлайна
/// и обновить данные, когда сеть появилась.
abstract interface class NetworkInfo {
  Future<bool> get isOnline;

  /// `true`/`false` при каждой смене состояния. Повторы подряд отфильтрованы.
  Stream<bool> get onStatusChange;
}

@LazySingleton(as: NetworkInfo)
class ConnectivityNetworkInfo implements NetworkInfo {
  ConnectivityNetworkInfo(this._connectivity, this._probe);

  final Connectivity _connectivity;
  final InternetProbe _probe;

  @override
  Future<bool> get isOnline async =>
      _confirm(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get onStatusChange =>
      _connectivity.onConnectivityChanged.asyncMap(_confirm).distinct();

  /// Нет ни одного подключения — точно офлайн, запрос не делаем.
  /// Подключение есть — подтверждаем через [InternetProbe].
  Future<bool> _confirm(List<ConnectivityResult> results) async {
    final bool connected =
        results.any((r) => r != ConnectivityResult.none);
    if (!connected) {
      return false;
    }
    return _probe.hasInternet();
  }
}
