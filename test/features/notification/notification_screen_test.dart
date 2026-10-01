import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setuchat/features/notification/presentation/notification_screen.dart';
import 'package:setuchat/helpers/di.dart';

void main() {
  setUp(() {
    diSetUp();
  });

  tearDown(() {
    locator.reset();
  });

  testWidgets(
      'NotificationScreen renders correctly, toggles filters, and marks all as read',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return const MaterialApp(
            home: NotificationScreen(),
          );
        },
      ),
    );

    await tester.pumpAndSettle();

    // 1. Verify Header and Titles
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Escalations and platform alerts'), findsOneWidget);

    // 2. Verify filter chips and action
    expect(find.text('All (4)'), findsOneWidget);
    expect(find.text('Unread (1)'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);

    // 3. Verify notification items
    expect(find.text('Trial Expired: softvence'), findsOneWidget);
    expect(find.text('Meta Delivery Failed'), findsOneWidget);

    // 4. Verify "Open in Inbox" appears for inbox-related notifications
    expect(find.text('Open in Inbox'), findsWidgets);

    // 5. Switch to 'Unread (1)' filter
    await tester.tap(find.text('Unread (1)'));
    await tester.pumpAndSettle();

    // Only unread notification is shown
    expect(find.text('Meta Delivery Failed'), findsOneWidget);
    expect(find.text('Trial Expired: softvence'), findsNothing);

    // 6. Switch back to 'All (4)' filter
    await tester.tap(find.text('All (4)'));
    await tester.pumpAndSettle();

    // 7. Tap 'Mark all read'
    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text('Unread (0)'), findsOneWidget);
    expect(find.text('Unread'), findsNothing);
  });
}
