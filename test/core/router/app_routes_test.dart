import 'package:evrika_shop/core/router/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('экран заказа внутри вкладки', () {
    expect(AppRoutes.orderDetails('12'), '/orders/12');
  });

  test('оплата из оформления — без repay, со страницы заказа — с repay', () {
    expect(AppRoutes.checkoutCard('12'), '/checkout/card/12');
    expect(AppRoutes.checkoutQr('12'), '/checkout/qr/12');
    expect(
      AppRoutes.checkoutCard('12', repay: true),
      '/checkout/card/12?repay=1',
    );
    expect(AppRoutes.checkoutQr('12', repay: true), '/checkout/qr/12?repay=1');
  });
}
