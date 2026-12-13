import 'dart:async';

import 'package:evrika_shop/features/auth/presentation/pages/login_page.dart';
import 'package:evrika_shop/features/auth/presentation/widgets/auth_info_banner.dart';
import 'package:evrika_shop/features/catalog/presentation/pages/catalog_page.dart';
import 'package:evrika_shop/features/home/presentation/pages/home_page.dart';
import 'package:evrika_shop/features/orders/presentation/pages/orders_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_auth.dart';

Finder _tab(String label) => find.descendant(
  of: find.byType(NavigationBar),
  matching: find.text(label),
);

void main() {
  testWidgets('гость: «Заказы» → вход; крестик → главная', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('гость: «Заказы» → вход → возврат в «Заказы»', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField).at(0),
      'emily.johnson@x.dummyjson.com',
    );
    await tester.enterText(find.byType(TextField).at(1), 'emilyspass');
    await tester.tap(find.widgetWithText(FilledButton, 'Войти'));
    await tester.pumpAndSettle();

    expect(find.byType(OrdersPage), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });

  testWidgets('пустая форма входа показывает ошибки полей', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Войти'));
    await tester.pumpAndSettle();

    expect(find.text('Заполните поле'), findsNWidgets(2));
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('вошедший сразу открывает «Заказы»', (tester) async {
    await tester.pumpWidget(await buildTestApp(user: testUser));
    await tester.pumpAndSettle();

    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();

    expect(find.byType(OrdersPage), findsOneWidget);
  });

  testWidgets('Профиль: «Выйти» → подтверждение → снова гость', (
    tester,
  ) async {
    await tester.pumpWidget(await buildTestApp(user: testUser));
    await tester.pumpAndSettle();
    await tester.tap(_tab('Профиль'));
    await tester.pumpAndSettle();
    expect(find.text('Emily Johnson'), findsOneWidget);

    await tester.tap(find.text('Выйти'));
    await tester.pumpAndSettle();
    // В диалоге «Отмена» ничего не меняет.
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(find.text('Emily Johnson'), findsOneWidget);

    await tester.tap(find.text('Выйти'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Выйти'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Emily Johnson'), findsNothing);
    expect(find.text('Войти или зарегистрироваться'), findsOneWidget);
  });

  testWidgets('сессия истекла → вход с баннером, после входа — обратно', (
    tester,
  ) async {
    final expired = StreamController<void>.broadcast();
    addTearDown(expired.close);
    await tester.pumpWidget(
      await buildTestApp(user: testUser, sessionExpired: expired.stream),
    );
    await tester.pumpAndSettle();
    await tester.tap(_tab('Каталог'));
    await tester.pumpAndSettle();

    expired.add(null);
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(AuthInfoBanner), findsOneWidget);
    expect(find.text('Сессия истекла. Войдите снова'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '+81 965 431 3024');
    await tester.enterText(find.byType(TextField).at(1), 'emilyspass');
    await tester.tap(find.widgetWithText(FilledButton, 'Войти'));
    await tester.pumpAndSettle();

    expect(find.byType(CatalogPage), findsOneWidget);
  });
}
