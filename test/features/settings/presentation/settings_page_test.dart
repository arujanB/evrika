import 'package:evrika_shop/features/settings/presentation/pages/settings_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_auth.dart';

Future<void> _openSettings(WidgetTester tester) async {
  await tester.pumpWidget(
    await buildTestApp(),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Профиль'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Настройки'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Профиль → Настройки, нижняя панель остаётся', (tester) async {
    await _openSettings(tester);

    expect(find.byType(SettingsPage), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('«Тёмная» сразу включает тёмную тему', (tester) async {
    await _openSettings(tester);

    await tester.tap(find.text('Тёмная'));
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(SettingsPage));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('«Қазақша» сразу переводит интерфейс', (tester) async {
    await _openSettings(tester);

    await tester.tap(find.text('Қазақша'));
    await tester.pumpAndSettle();

    expect(find.text('Баптаулар'), findsOneWidget);
    expect(find.text('Себет'), findsOneWidget);
  });
}
