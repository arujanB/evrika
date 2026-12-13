import 'package:material_ui/material_ui.dart';

/// Точки «какая страница открыта» под галереей или каруселью.
/// Активная точка шире и окрашена в `primary`.
class PageIndicator extends StatelessWidget {
  const PageIndicator({super.key, required this.count, required this.current});

  final int count;
  final int current;

  static const double _dot = 8;
  static const double _activeDot = 20;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == current ? _activeDot : _dot,
            height: _dot,
            decoration: BoxDecoration(
              color: i == current ? colors.primary : colors.outlineVariant,
              borderRadius: BorderRadius.circular(_dot / 2),
            ),
          ),
      ],
    );
  }
}
