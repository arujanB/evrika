// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:evrika_shop/core/network/network_module.dart' as _i649;
import 'package:evrika_shop/core/router/app_router.dart' as _i267;
import 'package:evrika_shop/core/storage/storage_module.dart' as _i94;
import 'package:evrika_shop/features/settings/data/datasources/settings_local_data_source.dart'
    as _i231;
import 'package:evrika_shop/features/settings/data/repositories/settings_repository_impl.dart'
    as _i508;
import 'package:evrika_shop/features/settings/domain/repositories/settings_repository.dart'
    as _i548;
import 'package:evrika_shop/features/settings/domain/usecases/get_settings.dart'
    as _i407;
import 'package:evrika_shop/features/settings/domain/usecases/save_language.dart'
    as _i238;
import 'package:evrika_shop/features/settings/domain/usecases/save_theme_mode.dart'
    as _i728;
import 'package:evrika_shop/features/settings/presentation/cubit/settings_cubit.dart'
    as _i1028;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive_ce/hive_ce.dart' as _i1055;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    final storageModule = _$StorageModule();
    gh.singleton<_i267.AppRouter>(() => _i267.AppRouter());
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.mockApiDio,
      instanceName: 'mockApi',
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dummyJsonDio,
      instanceName: 'dummyJson',
    );
    await gh.factoryAsync<_i1055.Box<String>>(
      () => storageModule.settingsBox,
      instanceName: 'settings',
      preResolve: true,
    );
    gh.lazySingleton<_i231.SettingsLocalDataSource>(
      () => _i231.SettingsLocalDataSource(
        gh<_i1055.Box<String>>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i548.SettingsRepository>(
      () => _i508.SettingsRepositoryImpl(gh<_i231.SettingsLocalDataSource>()),
    );
    gh.factory<_i407.GetSettings>(
      () => _i407.GetSettings(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i238.SaveLanguage>(
      () => _i238.SaveLanguage(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i728.SaveThemeMode>(
      () => _i728.SaveThemeMode(gh<_i548.SettingsRepository>()),
    );
    gh.factory<_i1028.SettingsCubit>(
      () => _i1028.SettingsCubit(
        gh<_i407.GetSettings>(),
        gh<_i728.SaveThemeMode>(),
        gh<_i238.SaveLanguage>(),
      ),
    );
    return this;
  }
}

class _$NetworkModule extends _i649.NetworkModule {}

class _$StorageModule extends _i94.StorageModule {}
