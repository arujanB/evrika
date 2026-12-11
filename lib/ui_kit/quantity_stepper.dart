import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';

/// Счётчик количества: «−», число, «+».
///
/// Сам значение не хранит: показывает [value] и сообщает новое через
/// [onChanged]. Кнопки выключаются на границах [min] и [max].
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;

  /// Верхняя граница. `null` — без ограничения.
  final int? max;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final max = this.max;
    final canDecrease = value > min;
    final canIncrease = max == null || value < max;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            tooltip: l10n.quantityDecrease,
            onPressed: canDecrease ? () => onChanged(value - 1) : null,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 32),
            child: Text(
              '$value',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.quantityIncrease,
            onPressed: canIncrease ? () => onChanged(value + 1) : null,
          ),
        ],
      ),
    );
  }
}
