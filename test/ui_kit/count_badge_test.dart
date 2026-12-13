import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

void main() {
  Future<void> pump(WidgetTester tester, int count) => tester.pumpWidget(
    wrapWithApp(
      Center(
        child: CountBadge(count: count, child: const Icon(Icons.shopping_cart)),
      ),
    ),
  );

  testWidgets('показывает число', (tester) async {
    await pump(tester, 3);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('0 — бейджа нет, иконка на месте', (tester) async {
    await pump(tester, 0);
    expect(find.text('0'), findsNothing);
    expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
  });

  testWidgets('больше 99 → «99+»', (tester) async {
    await pump(tester, 150);
    expect(find.text('99+'), findsOneWidget);
  });
}
