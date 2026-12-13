import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:injectable/injectable.dart';

import 'hive_boxes.dart';

/// Регистрирует в DI то, что нельзя пометить `@injectable` напрямую
/// (чужие классы вроде [Box]).
@module
abstract class StorageModule {
  /// `@preResolve`: DI дождётся открытия коробки до запуска приложения,
  /// поэтому дальше её можно читать синхронно.
  @preResolve
  @Named(HiveBoxes.settings)
  Future<Box<String>> get settingsBox =>
      Hive.openBox<String>(HiveBoxes.settings);

  @preResolve
  @Named(HiveBoxes.auth)
  Future<Box<String>> get authBox => Hive.openBox<String>(HiveBoxes.auth);

  @preResolve
  @Named(HiveBoxes.catalog)
  Future<Box<String>> get catalogBox => Hive.openBox<String>(HiveBoxes.catalog);

  @preResolve
  @Named(HiveBoxes.products)
  Future<Box<String>> get productsBox =>
      Hive.openBox<String>(HiveBoxes.products);

  @preResolve
  @Named(HiveBoxes.cart)
  Future<Box<String>> get cartBox => Hive.openBox<String>(HiveBoxes.cart);

  @preResolve
  @Named(HiveBoxes.orders)
  Future<Box<String>> get ordersBox => Hive.openBox<String>(HiveBoxes.orders);

  @preResolve
  @Named(HiveBoxes.home)
  Future<Box<String>> get homeBox => Hive.openBox<String>(HiveBoxes.home);

  /// Защищённое хранилище для токенов (см. `SecureTokenStorage`).
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
}
