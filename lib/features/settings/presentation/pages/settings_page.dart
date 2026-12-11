import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/entities/app_language.dart';
import '../../domain/entities/app_theme_mode.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/settings_state.dart';

/// Экран настроек: тема и язык.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final cubit = context.read<SettingsCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.settingsTheme, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<AppThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AppThemeMode.light,
                  icon: const Icon(Icons.light_mode_outlined),
                  label: Text(l10n.themeLight),
                ),
                ButtonSegment(
                  value: AppThemeMode.dark,
                  icon: const Icon(Icons.dark_mode_outlined),
                  label: Text(l10n.themeDark),
                ),
                ButtonSegment(
                  value: AppThemeMode.system,
                  icon: const Icon(Icons.brightness_auto_outlined),
                  label: Text(l10n.themeSystem),
                ),
              ],
              selected: {state.themeMode},
              // SegmentedButton отдаёт множество: у нас выбор всегда один.
              onSelectionChanged: (selected) =>
                  cubit.changeThemeMode(selected.first),
            ),
            const SizedBox(height: 24),
            Text(l10n.settingsLanguage, style: textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<AppLanguage>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AppLanguage.ru,
                  label: Text(l10n.languageRussian),
                ),
                ButtonSegment(
                  value: AppLanguage.kk,
                  label: Text(l10n.languageKazakh),
                ),
              ],
              selected: {state.language},
              onSelectionChanged: (selected) =>
                  cubit.changeLanguage(selected.first),
            ),
          ],
        ),
      ),
    );
  }
}
