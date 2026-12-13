import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/theme/theme_context.dart';

/// Бейдж скидки «−20%».
class DiscountBadge extends StatelessWidget {
  const DiscountBadge({super.key, required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.discount,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Text(
          AppLocalizations.of(context).discountBadge(percent),
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: colors.onDiscount, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
