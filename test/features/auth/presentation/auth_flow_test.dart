import 'dart:async';

import 'package:evrika_shop/features/auth/presentation/pages/login_page.dart';
import 'package:evrika_shop/features/auth/presentation/pages/register_page.dart';
import 'package:evrika_shop/features/auth/presentation/widgets/auth_info_banner.dart';
import 'package:evrika_shop/features/catalog/presentation/pages/catalog_page.dart';
import 'package:evrika_shop/features/home/presentation/pages/home_page.dart';
import 'package:evrika_shop/features/orders/presentation/pages/orders_page.dart';
import 'package:evrika_shop/features/settings/presentation/pages/profile_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_auth.dart';

Finder _tab(String label) => find.descendant(
  of: find.byType(NavigationBar),
  matching: find.text(label),
);

Future<void> _signIn(WidgetTester tester) async {
  await tester.enterText(
    find.byType(TextField).at(0),
    'emily.johnson@x.dummyjson.com',
  );
  await tester.enterText(find.byType(TextField).at(1), 'emilyspass');
  await tester.tap(find.widgetWithText(FilledButton, 'Войти'));
  await tester.pumpAndSettle();
}

Future<void> _openLoginFromProfile(WidgetTester tester) async {
  await tester.tap(_tab('Профиль'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Войти или зарегистрироваться'));
  await tester.pumpAndSettle();
  expect(find.byType(LoginPage), findsOneWidget);
}

Future<void> _register(WidgetTester tester) async {
  const values = ['Emily', 'Johnson', 'new@mail.kz', 'secret1', 'secret1'];
  for (var i = 0; i < values.length; i++) {
    await tester.enterText(find.byType(TextField).at(i), values[i]);
  }
  final Finder submit = find.widgetWithText(FilledButton, 'Зарегистрироваться');
  await tester.ensureVisible(submit);
  await tester.tap(submit);
  await tester.pumpAndSettle();
}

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

  // Регрессия: вход, открытый через push, redirect не видел — после
  // успешного входа экран не закрывался.
  testWidgets('Профиль → вход → войти → снова профиль', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await _openLoginFromProfile(tester);

    await _signIn(tester);

    expect(find.byType(LoginPage), findsNothing);
    expect(find.byType(ProfilePage), findsOneWidget);
    expect(find.text('Emily Johnson'), findsOneWidget);
  });

  testWidgets('Профиль → вход → крестик → снова профиль', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await _openLoginFromProfile(tester);

    await tester.tap(find.byType(CloseButton));
    await tester.pumpAndSettle();

    expect(find.byType(ProfilePage), findsOneWidget);
  });

  // Регрессия: '!keyReservation.contains(key)' — дубль страницы в навигаторе.
  testWidgets('Профиль → вход → регистрация → снова профиль', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await _openLoginFromProfile(tester);

    await tester.tap(find.text('Нет аккаунта? Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(RegisterPage), findsOneWidget);

    await _register(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(RegisterPage), findsNothing);
    expect(find.byType(ProfilePage), findsOneWidget);
  });

  testWidgets('Заказы → вход → регистрация → возврат в «Заказы»', (
    tester,
  ) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    await tester.tap(_tab('Заказы'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Нет аккаунта? Зарегистрироваться'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterPage), findsOneWidget);

    // «Уже есть аккаунт? Войти» возвращает на вход, оттуда — обычный вход.
    await tester.tap(find.text('Уже есть аккаунт? Войти'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    await tester.tap(find.text('Нет аккаунта? Зарегистрироваться'));
    await tester.pumpAndSettle();

    await _register(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(OrdersPage), findsOneWidget);
  });
}
