import 'package:material_ui/material_ui.dart';

import '../core/l10n/generated/app_localizations.dart';

/// Число в кружке поверх [child] (верхний правый угол): корзина,
/// колокольчик уведомлений. `0` и меньше — бейджа нет.
/// Больше [max] — «99+».
class CountBadge extends StatelessWidget {
  const CountBadge({
    super.key,
    required this.count,
    required this.child,
    this.max = 99,
  });

  final int count;
  final Widget child;
  final int max;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    final theme = Theme.of(context);
    final String text = count > max
        ? AppLocalizations.of(context).badgeOverflow(max)
        : '$count';
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        // Directional: в RTL-языках бейдж уйдёт в левый угол.
        PositionedDirectional(
          top: -6,
          end: -10,
          child: Container(
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.error,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              text,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onError,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
