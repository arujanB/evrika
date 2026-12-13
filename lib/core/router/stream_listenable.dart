import 'dart:async';

import 'package:flutter/foundation.dart';

/// Превращает стрим в [Listenable] для `GoRouter.refreshListenable`:
/// на каждое событие роутер заново вызывает redirect.
class StreamListenable extends ChangeNotifier {
  StreamListenable(Stream<Object?> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
