import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_app.dart';

/// Неразрывный пробел: им ru-локаль отделяет разряды.
const _nbsp = ' ';

Widget _card({int? oldPrice, VoidCallback? onTap}) => wrapWithApp(
  Center(
    child: SizedBox(
      width: 200,
      child: ProductCard(
        title: 'LG OLED55C4',
        price: 649990,
        oldPrice: oldPrice,
        onTap: onTap,
      ),
    ),
  ),
);

void main() {
  testWidgets('название и цена по локали', (tester) async {
    await tester.pumpWidget(_card());

    expect(find.text('LG OLED55C4'), findsOneWidget);
    expect(find.text('649${_nbsp}990 ₸'), findsOneWidget);
    expect(find.byType(DiscountBadge), findsNothing);
  });

  testWidgets('скидка: старая цена и бейдж', (tester) async {
    await tester.pumpWidget(_card(oldPrice: 799990));

    expect(find.text('799${_nbsp}990 ₸'), findsOneWidget);
    // (799 990 − 649 990) / 799 990 ≈ 18.75 % → 19
    expect(find.text('−19%'), findsOneWidget);
  });

  testWidgets('нажатие вызывает onTap, ripple обрезан карточкой', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(_card(onTap: () => taps++));

    await tester.tap(find.byType(ProductCard));
    expect(taps, 1);

    final Card card = tester.widget(find.byType(Card));
    expect(card.clipBehavior, Clip.antiAlias);
    expect(
      find.descendant(of: find.byType(Card), matching: find.byType(InkWell)),
      findsOneWidget,
    );
  });

  testWidgets('без фото — заглушка вместо картинки', (tester) async {
    await tester.pumpWidget(_card());

    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
  });
}
