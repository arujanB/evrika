import 'package:evrika_shop/features/catalog/presentation/pages/catalog_page.dart';
import 'package:evrika_shop/features/home/presentation/pages/home_page.dart';
import 'package:evrika_shop/features/settings/domain/entities/app_language.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/test_auth.dart';

void main() {
  testWidgets('на ru видны 5 вкладок, стартуем с главной', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(),
    );
    await tester.pumpAndSettle();

    final bar = find.byType(NavigationBar);
    for (final label in [
      'Главная',
      'Каталог',
      'Корзина',
      'Заказы',
      'Профиль',
    ]) {
      expect(
        find.descendant(of: bar, matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('сохранённый kk применяется на старте', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(language: AppLanguage.kk),
    );
    await tester.pumpAndSettle();

    expect(find.text('Басты бет'), findsWidgets);
    expect(find.text('Себет'), findsOneWidget);
    expect(find.text('Тапсырыстар'), findsOneWidget);
  });

  testWidgets('тап по «Каталог» открывает каталог', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Каталог'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CatalogPage), findsOneWidget);
  });
}
