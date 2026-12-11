import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('нажатие вызывает onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      wrapWithApp(PrimaryButton(label: 'Купить', onPressed: () => taps++)),
    );

    await tester.tap(find.text('Купить'));

    expect(taps, 1);
  });

  testWidgets('в isLoading показывает индикатор и не нажимается', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      wrapWithApp(
        PrimaryButton(
          label: 'Купить',
          isLoading: true,
          onPressed: () => taps++,
        ),
      ),
    );

    expect(find.text('Купить'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(FilledButton));

    expect(taps, 0);
  });
}
