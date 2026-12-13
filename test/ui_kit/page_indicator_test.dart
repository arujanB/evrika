import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

void main() {
  testWidgets('точка на каждую страницу, активная шире', (tester) async {
    await tester.pumpWidget(
      wrapWithApp(const Center(child: PageIndicator(count: 3, current: 1))),
    );
    await tester.pumpAndSettle();

    final List<Size> sizes = [
      for (final e in find.byType(AnimatedContainer).evaluate())
        tester.getSize(find.byWidget(e.widget)),
    ];
    expect(sizes, hasLength(3));
    expect(sizes[1].width, greaterThan(sizes[0].width));
    expect(sizes[0].width, sizes[2].width);
  });
}
