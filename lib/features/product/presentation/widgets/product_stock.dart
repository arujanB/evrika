import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_context.dart';

/// Наличие: «В наличии», «Осталось 3 шт.» или «Нет в наличии».
class ProductStock extends StatelessWidget {
  const ProductStock({super.key, required this.stock});

  final int stock;

  /// С какого остатка показываем «Осталось N шт.».
  static const int lowStockThreshold = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = context.appColors;
    final (IconData icon, Color color, String text) = switch (stock) {
      <= 0 => (Icons.cancel_outlined, theme.colorScheme.error, l10n.stockOut),
      <= lowStockThreshold => (
        Icons.error_outline,
        colors.warning,
        l10n.stockLow(stock),
      ),
      _ => (Icons.check_circle_outline, colors.success, l10n.stockIn),
    };
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 6),
        Text(text, style: theme.textTheme.bodyMedium?.copyWith(color: color)),
      ],
    );
  }
}
