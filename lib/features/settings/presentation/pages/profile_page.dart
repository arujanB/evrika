import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/router/app_routes.dart';
import '../../../auth/domain/entities/user.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

/// Вкладка «Профиль»: вход или данные пользователя, настройки, выход.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final AuthState auth = context.watch<AuthCubit>().state;
    final User? user = switch (auth) {
      Authenticated(:final user) => user,
      _ => null,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navProfile)),
      body: ListView(
        children: [
          if (user != null)
            _UserTile(user: user)
          else
            ListTile(
              leading: const Icon(Icons.login),
              title: Text(l10n.profileSignIn),
              subtitle: Text(l10n.profileGuestHint),
              trailing: const Icon(Icons.chevron_right),
              // Только go, не push: redirect видит лишь адрес, открытый
              // через go, и после входа сам вернёт в профиль (см. AppRoutes.login).
              onTap: () => context.go(
                AppRoutes.withFrom(AppRoutes.login, AppRoutes.profile),
              ),
            ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(l10n.settingsTitle),
            trailing: const Icon(Icons.chevron_right),
            // push: экран кладётся поверх профиля внутри вкладки,
            // нижняя панель остаётся, «назад» вернёт в профиль.
            onTap: () => context.push(AppRoutes.settings),
          ),
          if (user != null) const _LogoutTile(),
        ],
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  const _UserTile({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final String? imageUrl = user.imageUrl;
    return ListTile(
      leading: CircleAvatar(
        foregroundImage: imageUrl == null
            ? null
            : CachedNetworkImageProvider(imageUrl),
        // Пока фото грузится (или его нет) — первая буква имени.
        child: Text(user.fullName.characters.take(1).toString().toUpperCase()),
      ),
      title: Text(user.fullName),
      subtitle: Text(user.email),
    );
  }
}

class _LogoutTile extends StatelessWidget {
  const _LogoutTile();

  Future<void> _confirmLogout(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final bool confirmed =
        await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(l10n.profileLogoutConfirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.commonCancel),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.profileLogout),
              ),
            ],
          ),
        ) ??
        false;
    if (confirmed && context.mounted) {
      await context.read<AuthCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(Icons.logout, color: colors.error),
      title: Text(
        AppLocalizations.of(context).profileLogout,
        style: TextStyle(color: colors.error),
      ),
      onTap: () => _confirmLogout(context),
    );
  }
}
