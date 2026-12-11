import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';

/// Глобальный контейнер зависимостей.
final GetIt getIt = GetIt.instance;

/// Регистрирует все классы с аннотациями @injectable / @singleton / @module.
/// Код регистрации генерирует build_runner в `injection.config.dart`.
@InjectableInit()
Future<void> configureDependencies() async => getIt.init();
