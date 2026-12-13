import 'package:evrika_shop/features/home/presentation/pages/home_page.dart';
import 'package:evrika_shop/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:evrika_shop/features/notifications/presentation/pages/notifications_page.dart';
import 'package:evrika_shop/features/notifications/presentation/widgets/notifications_bell.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_auth.dart';
import '../../../helpers/test_notifications.dart';
import '../../../ui_kit/test_app.dart';

void main() {
  /// Колокольчик отдельно: cubit уже загрузил [unread] непрочитанных
  /// и [read] прочитанных уведомлений.
  Future<NotificationsCubit> pumpBell(
    WidgetTester tester, {
    required int unread,
    int read = 0,
  }) async {
    final cubit = buildTestNotificationsCubit(
      notifications: [
        for (var i = 0; i < unread; i++) testNotification(id: 'u$i'),
        for (var i = 0; i < read; i++)
          testNotification(id: 'r$i', isRead: true),
      ],
    );
    await cubit.load(1);
    addTearDown(cubit.close);
    await tester.pumpWidget(
      wrapWithApp(
        BlocProvider.value(value: cubit, child: const NotificationsBell()),
      ),
    );
    return cubit;
  }

  Finder badgeText(String text) => find.descendant(
    of: find.byType(NotificationsBell),
    matching: find.text(text),
  );

  testWidgets('3 непрочитанных → «3» (прочитанные не считаются)', (
    tester,
  ) async {
    await pumpBell(tester, unread: 3, read: 2);

    expect(badgeText('3'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_active_outlined), findsOneWidget);
  });

  testWidgets('всё прочитано → без бейджа, только колокольчик', (tester) async {
    await pumpBell(tester, unread: 0, read: 2);

    expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(NotificationsBell),
        matching: find.byType(Text),
      ),
      findsNothing,
    );
  });

  testWidgets('больше 99 → «99+»', (tester) async {
    await pumpBell(tester, unread: 120);

    expect(badgeText('99+'), findsOneWidget);
  });

  testWidgets('прочитали уведомление → счётчик уменьшился', (tester) async {
    final cubit = await pumpBell(tester, unread: 2);

    await cubit.open(cubit.state.items.first);
    await tester.pump();

    expect(badgeText('1'), findsOneWidget);
  });

  group('на главной', () {
    testWidgets('гость колокольчик не видит', (tester) async {
      await tester.pumpWidget(await buildTestApp());
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
      expect(find.byType(NotificationsBell), findsNothing);
    });

    testWidgets('вошедший видит счётчик, тап открывает уведомления', (
      tester,
    ) async {
      await tester.pumpWidget(
        await buildTestApp(
          user: testUser,
          notifications: [
            testNotification(id: '1'),
            testNotification(id: '2', isRead: true),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(badgeText('1'), findsOneWidget);

      await tester.tap(find.byType(NotificationsBell));
      await tester.pumpAndSettle();

      expect(find.byType(NotificationsPage), findsOneWidget);
      expect(find.text('Новая акция'), findsNWidgets(2));
    });
  });
}
