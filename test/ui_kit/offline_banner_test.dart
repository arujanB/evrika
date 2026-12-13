import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_app.dart';

void main() {
  testWidgets('без времени — общий текст', (tester) async {
    await tester.pumpWidget(wrapWithApp(const OfflineBanner()));

    expect(find.text('Нет сети. Показаны сохранённые данные'), findsOneWidget);
  });

  testWidgets('со временем последнего обновления', (tester) async {
    await tester.pumpWidget(
      wrapWithApp(OfflineBanner(updatedAt: DateTime(2026, 12, 13, 14, 5))),
    );

    expect(find.textContaining('Нет сети. Обновлено 13'), findsOneWidget);
    expect(find.textContaining('14:05'), findsOneWidget);
  });
}
