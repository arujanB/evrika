import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../domain/entities/product.dart';

/// Подпись характеристики из ARB по ключу. Неизвестный ключ — как есть.
String specLabel(AppLocalizations l10n, String key) => switch (key) {
  'brand' => l10n.specBrand,
  'sku' => l10n.specSku,
  'weight' => l10n.specWeight,
  'dimensions' => l10n.specDimensions,
  'warranty' => l10n.specWarranty,
  'diagonal' => l10n.specDiagonal,
  'resolution' => l10n.specResolution,
  'refreshRate' => l10n.specRefreshRate,
  'capacity' => l10n.specCapacity,
  'energyClass' => l10n.specEnergyClass,
  'power' => l10n.specPower,
  'connection' => l10n.specConnection,
  'batteryLife' => l10n.specBatteryLife,
  _ => key,
};

/// Таблица характеристик: подпись слева, значение справа.
class ProductSpecs extends StatelessWidget {
  const ProductSpecs({super.key, required this.specs});

  final List<ProductSpec> specs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        for (var i = 0; i < specs.length; i++) ...[
          if (i > 0) const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    specLabel(l10n, specs[i].key),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: Text(
                    specs[i].value,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
