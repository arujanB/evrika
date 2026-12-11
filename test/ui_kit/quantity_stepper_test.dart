import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

IconButton _button(WidgetTester tester, IconData icon) => tester.widget(
  find.ancestor(of: find.byIcon(icon), matching: find.byType(IconButton)),
);

void main() {
  testWidgets('«+» и «−» сообщают новое значение', (tester) async {
    final values = <int>[];
    await tester.pumpWidget(
      wrapWithApp(QuantityStepper(value: 3, onChanged: values.add)),
    );

    expect(find.text('3'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.remove));

    expect(values, [4, 2]);
  });

  testWidgets('на min кнопка «−» неактивна', (tester) async {
    await tester.pumpWidget(
      wrapWithApp(QuantityStepper(value: 1, onChanged: (_) {})),
    );

    expect(_button(tester, Icons.remove).onPressed, isNull);
    expect(_button(tester, Icons.add).onPressed, isNotNull);
  });

  testWidgets('на max кнопка «+» неактивна', (tester) async {
    await tester.pumpWidget(
      wrapWithApp(QuantityStepper(value: 5, max: 5, onChanged: (_) {})),
    );

    expect(_button(tester, Icons.add).onPressed, isNull);
    expect(_button(tester, Icons.remove).onPressed, isNotNull);
  });
}
