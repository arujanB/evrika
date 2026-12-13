import 'package:evrika_shop/core/router/app_link.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('категория', () {
    expect(AppLink.parse('/catalog/tv'), const CategoryLink('tv'));
    expect(AppLink.parse(' /catalog/audio/ '), const CategoryLink('audio'));
  });

  test('товар', () {
    expect(AppLink.parse('/product/10001'), const ProductLink(10001));
  });

  test('неизвестное и чужое → null', () {
    for (final String? raw in [
      null,
      '',
      '/catalog',
      '/product/abc',
      '/product/0',
      '/orders/1',
      '/catalog/tv/extra',
      'https://evil.com/catalog/tv',
      '//evil.com/catalog/tv',
    ]) {
      expect(AppLink.parse(raw), isNull, reason: '$raw');
    }
  });
}
