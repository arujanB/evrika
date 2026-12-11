import 'package:evrika_shop/app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('App показывает строку на русском', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Каркас приложения готов'), findsOneWidget);
  });

  testWidgets('App показывает строку на казахском', (tester) async {
    await tester.pumpWidget(const App(locale: Locale('kk')));
    await tester.pumpAndSettle();

    expect(find.text('Қосымша қаңқасы дайын'), findsOneWidget);
  });
}
