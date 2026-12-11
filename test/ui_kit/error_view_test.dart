import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_app.dart';

void main() {
  testWidgets('показывает общий текст и вызывает onRetry', (tester) async {
    var retries = 0;
    await tester.pumpWidget(wrapWithApp(ErrorView(onRetry: () => retries++)));

    expect(find.text('Что-то пошло не так'), findsOneWidget);
    await tester.tap(find.text('Повторить'));

    expect(retries, 1);
  });

  testWidgets('показывает переданный текст', (tester) async {
    await tester.pumpWidget(
      wrapWithApp(ErrorView(message: 'Нет сети', onRetry: () {})),
    );

    expect(find.text('Нет сети'), findsOneWidget);
  });
}
