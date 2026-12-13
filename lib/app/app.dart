import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/l10n/l10n_delegates.dart';
import '../core/theme/app_theme.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../features/cart/presentation/cubit/cart_cubit.dart';
import '../features/notifications/presentation/cubit/notifications_cubit.dart';
import '../features/notifications/presentation/widgets/notifications_sync.dart';
import '../features/settings/presentation/cubit/settings_cubit.dart';
import '../features/settings/presentation/cubit/settings_state.dart';
import 'settings_mapping.dart';

class App extends StatelessWidget {
  const App({
    super.key,
    required this.router,
    required this.settingsCubit,
    required this.authCubit,
    required this.cartCubit,
    required this.notificationsCubit,
  });

  /// Роутер и cubit-ы передаём снаружи (из DI), чтобы в тестах дать свои.
  final GoRouter router;
  final SettingsCubit settingsCubit;
  final AuthCubit authCubit;
  final CartCubit cartCubit;
  final NotificationsCubit notificationsCubit;

  @override
  Widget build(BuildContext context) {
    // .value: cubit-ы созданы снаружи и живут всё время работы приложения.
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: settingsCubit),
        BlocProvider.value(value: authCubit),
        BlocProvider.value(value: cartCubit),
        BlocProvider.value(value: notificationsCubit),
      ],
      // При смене темы/языка перестраивается MaterialApp — изменения
      // применяются сразу, без перезапуска.
      // Вошёл/вышел → загрузить/очистить уведомления.
      child: NotificationsSync(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) => MaterialApp.router(
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode.toThemeMode(),
            locale: settings.language.toLocale(),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            routerConfig: router,
          ),
        ),
      ),
    );
  }
}
