import 'package:evrika_shop/features/catalog/domain/entities/category.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_auth.dart';

Future<void> _openCatalog(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Каталог'),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('категории с названиями из ARB', (tester) async {
    await tester.pumpWidget(
      await buildTestApp(
        categories: const [
          Category(
            id: 'smartphones',
            source: CategorySource.dummyJson,
            slug: 'smartphones',
          ),
          Category(id: 'tv', source: CategorySource.evrika),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await _openCatalog(tester);

    expect(find.text('Смартфоны'), findsOneWidget);
    expect(find.text('Телевизоры'), findsOneWidget);
  });

  testWidgets('нет сети и кэша → ошибка с «Повторить»', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    await _openCatalog(tester);

    expect(find.text('Нет подключения к интернету'), findsOneWidget);
    expect(find.text('Повторить'), findsOneWidget);
  });
}
