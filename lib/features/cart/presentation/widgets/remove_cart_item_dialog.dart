import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';

/// Спросить, удалять ли [title] из корзины.
/// `true` — «Удалить»; `false` — «Отмена» или закрыли диалог мимо кнопок.
Future<bool> showRemoveCartItemDialog(
  BuildContext context,
  String title,
) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return AlertDialog(
        title: Text(l10n.cartRemoveTitle),
        content: Text(l10n.cartRemoveMessage(title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(l10n.cartRemove),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}
