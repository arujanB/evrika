import 'package:injectable/injectable.dart';

import 'network_info.dart';

/// Use case: следить за сетью. `true` — сеть появилась, `false` — пропала.
///
/// Нужен cubit-ам: при появлении сети они сами обновляют данные,
/// а напрямую к [NetworkInfo] cubit обращаться не должен.
@injectable
class WatchNetworkStatus {
  const WatchNetworkStatus(this._networkInfo);

  final NetworkInfo _networkInfo;

  Stream<bool> call() => _networkInfo.onStatusChange;
}
