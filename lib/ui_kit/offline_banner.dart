import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/theme/theme_context.dart';

/// Полоса «Нет сети. Обновлено 13 дек., 14:05» над данными из кэша.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, this.updatedAt});

  /// Когда данные обновлялись с сервера. `null` — неизвестно.
  final DateTime? updatedAt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.appColors;
    final DateTime? updatedAt = this.updatedAt;
    return ColoredBox(
      color: colors.offlineBanner,
      child: SafeArea(
        top: false,
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.cloud_off, size: 18, color: colors.onOfflineBanner),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  updatedAt == null
                      ? l10n.offlineBanner
                      : l10n.offlineBannerUpdated(updatedAt),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colors.onOfflineBanner),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
