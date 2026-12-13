import 'package:evrika_shop/features/home/domain/entities/promo_banner.dart';
import 'package:evrika_shop/features/home/presentation/widgets/banner_carousel.dart';
import 'package:evrika_shop/ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui_kit/test_app.dart';

// Пустой imageUrl: в тестах фото не грузим, виден плейсхолдер.
const _banners = [
  PromoBanner(id: '1', imageUrl: '', link: '/catalog/tv', order: 1),
  PromoBanner(id: '2', imageUrl: '', link: '/product/10001', order: 2),
  PromoBanner(id: '3', imageUrl: '', order: 3),
];

int _current(WidgetTester tester) =>
    tester.widget<PageIndicator>(find.byType(PageIndicator)).current;

void main() {
  Future<List<PromoBanner>> pump(
    WidgetTester tester, {
    List<PromoBanner> banners = _banners,
  }) async {
    final tapped = <PromoBanner>[];
    await tester.pumpWidget(
      wrapWithApp(BannerCarousel(banners: banners, onTap: tapped.add)),
    );
    return tapped;
  }

  testWidgets('листает сама по кругу: 1 → 2 → 3 → 1', (tester) async {
    await pump(tester);
    expect(_current(tester), 0);

    for (final expected in [1, 2, 0]) {
      await tester.pump(BannerCarousel.defaultInterval);
      await tester.pumpAndSettle();
      expect(_current(tester), expected);
    }
  });

  testWidgets('тап отдаёт баннер текущей страницы', (tester) async {
    final tapped = await pump(tester);

    await tester.tap(find.bySemanticsLabel('Акция 1 из 3'));
    await tester.pump(BannerCarousel.defaultInterval);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Акция 2 из 3'));

    expect(tapped.map((b) => b.id), ['1', '2']);
  });

  testWidgets('пока палец на карусели, автопрокрутки нет', (tester) async {
    await pump(tester);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(PageView)),
    );
    // Больше порога касания (kTouchSlop = 18), иначе drag не начнётся.
    await gesture.moveBy(const Offset(-20, 0));
    await gesture.moveBy(const Offset(-20, 0));
    await tester.pump(BannerCarousel.defaultInterval * 2);
    await tester.pump(BannerCarousel.slideDuration);
    expect(_current(tester), 0);

    // Отпустили — таймер снова идёт и листает на одну страницу.
    await gesture.up();
    await tester.pumpAndSettle();
    final int afterRelease = _current(tester);
    await tester.pump(BannerCarousel.defaultInterval);
    await tester.pumpAndSettle();
    expect(_current(tester), (afterRelease + 1) % _banners.length);
  });

  testWidgets('один баннер — без точек и без прокрутки', (tester) async {
    await pump(tester, banners: [_banners.first]);
    await tester.pump(BannerCarousel.defaultInterval * 2);

    expect(find.byType(PageIndicator), findsNothing);
    expect(find.bySemanticsLabel('Акция 1 из 1'), findsOneWidget);
  });
}
