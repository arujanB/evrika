import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

/// Глобальный контейнер зависимостей.
final GetIt getIt = GetIt.instance;

/// Регистрирует все классы с аннотациями @injectable / @singleton / @module.
/// Код регистрации генерирует build_runner в `injection.config.dart`.
@InjectableInit()
Future<void> configureDependencies() async {
  // Hive нужно инициализировать до открытия коробок в StorageModule.
  await Hive.initFlutter();
  await getIt.init();
}
