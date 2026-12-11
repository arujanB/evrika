import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';

/// Вкладка «Профиль». Пока только пункт «Настройки».
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navProfile)),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(l10n.settingsTitle),
            trailing: const Icon(Icons.chevron_right),
            // push: экран кладётся поверх профиля внутри вкладки,
            // нижняя панель остаётся, «назад» вернёт в профиль.
            onTap: () => context.push(AppRoutes.settings),
          ),
        ],
      ),
    );
  }
}
